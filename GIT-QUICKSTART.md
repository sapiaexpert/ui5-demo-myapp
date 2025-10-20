# 🎯 Guía Rápida: Git + GitHub

## ✅ **Estado Actual**
Git NO está configurado en tu sistema PATH, aunque dices tenerlo instalado.

---

## 📋 **Pasos Simples**

### **1. Verificar/Instalar Git**
```cmd
D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp\check-git.bat
```

Si Git no aparece instalado:
- Descarga: https://git-scm.com/download/win
- Instala con las opciones por defecto
- **Reinicia CMD** después de instalar

---

### **2. Configurar Git (PRIMERA VEZ)**
```cmd
git config --global user.name "Tu Nombre"
git config --global user.email "tu-email@ejemplo.com"
```

---

### **3. Inicializar Repositorio**
```cmd
D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp\git-setup.bat
```

Este script:
- ✅ Inicializa Git
- ✅ Agrega todos los archivos
- ✅ Crea el primer commit
- ✅ Te dice qué hacer después

---

### **4. Crear Repositorio en GitHub**

#### Opción A: Via Web
1. Ve a: https://github.com/new
2. Nombre: `ui5-demo-myapp`
3. ❌ NO marques "Initialize with README"
4. Click "Create repository"

#### Opción B: Via GitHub CLI (si lo tienes)
```cmd
gh repo create ui5-demo-myapp --public --source=. --remote=origin --push
```

---

### **5. Conectar con GitHub**

Reemplaza `TU-USUARIO` con tu username:

```cmd
cd D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp
git remote add origin https://github.com/TU-USUARIO/ui5-demo-myapp.git
git branch -M main
git push -u origin main
```

Cuando pida credenciales:
- **Username:** Tu usuario de GitHub
- **Password:** Tu Personal Access Token (NO tu contraseña)

---

### **6. Crear Personal Access Token**

1. Ve a: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Nombre: `UI5 Development`
4. Selecciona: ✅ `repo`
5. Click "Generate token"
6. **¡COPIA Y GUARDA EL TOKEN!** (no lo verás de nuevo)

---

### **7. Subir Cambios Futuros**

```cmd
D:\2024\GEMINI\MisterSAPPM\UI5Projects\com.demo.myapp\push-to-github.bat
```

O manualmente:
```cmd
git add .
git commit -m "feat: descripción del cambio"
git push
```

---

## 🎨 **Archivos de Ayuda Creados**

| Archivo | Propósito |
|---------|-----------|
| `check-git.bat` | Verifica instalación de Git |
| `git-setup.bat` | Inicializa repositorio local |
| `push-to-github.bat` | Sube cambios a GitHub |
| `GIT-SETUP-GUIDE.md` | Guía completa detallada |
| `README-GITHUB.md` | README profesional para GitHub |

---

## ⚡ **Flujo de Trabajo Diario**

```
1. Haces cambios en el código
   ↓
2. git add .
   ↓
3. git commit -m "feat: nueva funcionalidad"
   ↓
4. git push
   ↓
5. ✅ Cambios en GitHub
```

O simplemente: `push-to-github.bat`

---

## 🆘 **Problemas Comunes**

### Git no se reconoce
**Solución:** Reinicia CMD o agrega Git al PATH:
- Ve a: Panel de Control → Sistema → Variables de entorno
- Agrega: `C:\Program Files\Git\bin` al PATH

### "Support for password authentication was removed"
**Solución:** Usa un Personal Access Token, no tu contraseña.

### "remote origin already exists"
**Solución:**
```cmd
git remote remove origin
git remote add origin https://github.com/TU-USUARIO/repo.git
```

---

## 📞 **¿Necesitas Ayuda?**

1. Lee: `GIT-SETUP-GUIDE.md` (guía completa)
2. Ejecuta: `check-git.bat` (diagnóstico)
3. Pregunta a Claude en VS Code 😊

---

## ✅ **Checklist**

- [ ] Git instalado
- [ ] Git configurado (nombre + email)
- [ ] Repositorio local inicializado
- [ ] Primer commit creado
- [ ] Repositorio GitHub creado
- [ ] Personal Access Token generado
- [ ] Remote origin configurado
- [ ] Código subido a GitHub
- [ ] Verificado en GitHub que todo está

---

**Tiempo total:** ~10-15 minutos

¡Suerte! 🚀
