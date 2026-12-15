# Лабораторні роботи з СПтаАОС
- Павленко Вікторія Олександрівна, гр. ПІ-242
- Середовище роботи: Ubuntu 24.04 LTS (VirtualBox)

## Структура репозиторію
- `scripts/` — основний скрипт проєкту:
  - `count_files.sh` — скрипт підрахунку звичайних файлів у `/etc` та інших директоріях із підтримкою прапорців `-r`, `-e`, `-h`
- `lab_2/` — додаткові скрипти для лабораторної роботи 2:
  - `count_files_ext.sh` — з розширеними функціями
  - `count_files_adv.sh` — завдання для самостійної роботи
- `lab_4/`, `lab_5/`, `packaging/` — файли для збірки RPM та DEB пакетів 
- `lab_7_8/` — конфігурація Docker Compose, Nginx та резервного копіювання Jenkins

## Використання
```bash
./scripts/count_files.sh
./lab_2/count_files_adv.sh /etc conf rec
```

## Лабораторні роботи №7 та №8
<img width="1188" height="693" alt="Знімок екрана 2026-12-13 030839" src="https://github.com/user-attachments/assets/b96f2781-751c-4d1d-88ea-cf691d35c5ed" />
<img width="1196" height="725" alt="Знімок екрана 2026-12-13 031736" src="https://github.com/user-attachments/assets/0615cadc-4572-46c0-a0c3-3e7842df9eb7" />


