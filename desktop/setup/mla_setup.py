import hashlib
import tkinter as tk
from tkinter import filedialog, messagebox
from pathlib import Path
import webbrowser

APP_TITLE = "MLA Desktop Setup"
GITHUB_ACTIONS = "https://github.com/tobiasraposopao-dotcom/MLA-Official-Repository/actions"

class SetupApp:
    def __init__(self, root):
        self.root = root
        self.root.title(APP_TITLE)
        self.root.geometry("560x390")
        self.root.minsize(500, 350)
        self.iso_path = None
        tk.Label(root, text="MLA Desktop", font=("Segoe UI", 22, "bold")).pack(pady=(22, 4))
        tk.Label(root, text="Assistente de preparação — versão experimental",
                 font=("Segoe UI", 10)).pack(pady=(0, 18))
        tk.Label(root, text="1. Escolha a imagem ISO da MLA Desktop:",
                 font=("Segoe UI", 11, "bold")).pack(anchor="w", padx=28)
        self.path_label = tk.Label(root, text="Nenhum arquivo selecionado",
                                   wraplength=490, fg="#555")
        self.path_label.pack(anchor="w", padx=28, pady=7)
        tk.Button(root, text="Selecionar arquivo ISO", command=self.choose_iso,
                  width=25).pack(pady=5)
        tk.Button(root, text="Verificar arquivo ISO", command=self.verify_iso,
                  width=25).pack(pady=5)
        tk.Button(root, text="Abrir testes e downloads no GitHub",
                  command=lambda: webbrowser.open(GITHUB_ACTIONS),
                  width=33).pack(pady=5)
        self.status = tk.Label(root, text="Aguardando seleção da ISO.",
                               wraplength=500, justify="center")
        self.status.pack(pady=12)
        tk.Label(root,
                 text=("AVISO: esta versão apenas verifica o arquivo e mostra informações. "
                       "Ela NÃO instala o sistema, não cria pendrive inicializável e não "
                       "altera discos ou partições."),
                 wraplength=500, justify="center", fg="#8a3b00",
                 font=("Segoe UI", 9, "bold")).pack(side="bottom", padx=22, pady=18)

    def choose_iso(self):
        selected = filedialog.askopenfilename(
            title="Escolha a ISO da MLA Desktop",
            filetypes=[("Imagens ISO", "*.iso"), ("Todos os arquivos", "*.*")]
        )
        if selected:
            self.iso_path = Path(selected)
            self.path_label.config(text=str(self.iso_path))
            self.status.config(text="ISO selecionada. Clique em Verificar arquivo ISO.")

    def verify_iso(self):
        if not self.iso_path:
            messagebox.showinfo("MLA Desktop", "Primeiro selecione um arquivo ISO.")
            return
        try:
            if not self.iso_path.is_file():
                raise ValueError("O arquivo selecionado não foi encontrado.")
            size = self.iso_path.stat().st_size
            if size == 0:
                raise ValueError("O arquivo está vazio.")
            digest = hashlib.sha256()
            with self.iso_path.open("rb") as stream:
                for chunk in iter(lambda: stream.read(1024 * 1024), b""):
                    digest.update(chunk)
            with self.iso_path.open("rb") as stream:
                stream.seek(32769)
                signature = stream.read(5)
            looks_like_iso = signature == b"CD001"
            result = (
                f"Arquivo: {self.iso_path.name}\n"
                f"Tamanho: {size / (1024 ** 3):.2f} GB\n"
                f"SHA-256: {digest.hexdigest()}\n"
                f"Assinatura ISO 9660: {'encontrada' if looks_like_iso else 'não identificada'}\n\n"
                "Esta verificação básica não prova que o sistema inicializa ou instala."
            )
            self.status.config(text="Verificação concluída. Consulte os detalhes.")
            messagebox.showinfo("Resultado da verificação", result)
        except Exception as exc:
            self.status.config(text="Não foi possível verificar o arquivo.")
            messagebox.showerror("Erro", str(exc))

if __name__ == "__main__":
    root = tk.Tk()
    SetupApp(root)
    root.mainloop()
