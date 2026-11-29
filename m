Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980963;
	b=aU97hMsz6/z5uPCl0RinmxZHN6lWI5AnTs+M5ut7Sxo2DKCA97kxlEKIDthwigHZVKRZ
	 X264yV/DYebmEDYZEgp8ZvHZYv4rSMMT5ObwUh+MQktRNvAJBXcWQKxn78d5mOhqIar4+
	 DwVhPU9Kerd6FIXYtkhcxD9OsOzXe/Fiq2wnTlppMc3V6RheXzoFz8ljsotfyGW/SIVav
	 FMkb8hTquPuEWGpgJj1+taPU3SwyW5aHD9pDPUpW96S0hrbbsao6yk/U7MSOcpC0/uYH/
	 Q847Np5YzU0cNLFniE3We0TjmIKiO6VID1jhvj6VvcrIoM7EiYhwAcddUwRHGkhId5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
	b=jEupJZVzhkF/PLpqlcPSB9vHfgNWwBJB18TqZLvMv1rIOLHxf8nZMqP1l/wmcU8+IkhL
	 RjFXcthG4I+RaxpSxP/yZ+AwYm5mnTAaYVmUC1qrlHN+06NZIQeBQ7zihu53NfBKKOT2r
	 ON9eAyUen6E59Z3pvErQKqznLOiOdxUASakIELJbOUKwDvnYYDH6oaMM6czaxz3sVGH+M
	 /9HPtLD3VJ8uf1AWEvFSmkiTcBKSQpqpm9ZBHYH8C0pgz8NVhCKM7VYY1fMU3wTQ/c+dq
	 J5bhQ2Prxe+iVxDZYTnLUoMCbDzuOPotoi9YRAWusYrtpSt0XyGfdkk6OdYLy0+ZbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MttnD0Lk;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D22A606A323
	for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 19:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D22A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MttnD0Lk
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso90617751fa.2
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980962; x=1796585762; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=MttnD0LkiCwQf2YZMxO6nMqUaMKHEMCicWHM/hbnobvXlryHGy+Qo7OujIM2VtfQcH
         GatKOLIWFS/iOwNvrFXK4WkoR3cyvZvs7Rwf2vZwTiSLVNgOY/X2XZU9ZK8tEtjX158/
         ysGt0nS5fJ2vqRc0vmCmwiBF1F35f2mtSfB4JZ3uZrroysDNHpOZnmoFPwadnf4VX2j6
         PUjBnvKGbqmxAWuZkv0IKWBxidCqOTiBM2hXUou7Jo8MjBNDDnDdq4l2IdADOpw1FCBt
         DYWDkyky0xmMuKj9zcosHeKO/+vVr3QQHjZ1DB0LGQAKxB14n95jkXzezPF7bPZXl7fe
         wSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980962; x=1796585762;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=zacU/Q0J83CrsNJgm8uEiLutxQzWLtG4UkBrDE9dIKqPVjRpUL49ef5sC077QeCLzu
         10/pDB/5kKA40YjsFjtlri6G/MSE0Uoih2RH/rcjxJx2k3ClbJrl18K8o5h1E/0L11nN
         ADNzWIZ5FIEx4ZS449z4hXmZzZUQbBY+x5X54L/Z1/9qPaqPacNNAZ3o93yqHpgfzIZJ
         MOYNHmxfg0zLoyScksTI5prQZogTgxZQvnUaOeSo9njInHuW6ep2QTxHLDY/l6mcfDP7
         cVKx+qORgfVmyrFciHwa63gnADk8DtUZbuNjEIItZg0IoBGLQb6JVldeR+JXjrWQ8Cfi
         ZsWw==
X-Forwarded-Encrypted: i=1; AL+hErFKfQ9J/CTjzxFrPGxaOynBXxLdfyyOJrHEb9YCfrXAKsG+NKDc1IL8sDGDAikDSM2vWxwfx1Fyo5qvk/5lYkWQ0w==@vger.kernel.org
X-Gm-Message-State: APuU4Z83DKX7cDiznwawJ0uky6C4DtWfEEgZoeVDz4tk+Qi+7h8NOQWy
	zCMJLUD/z2BgsC7ffEiRE+tZ8USeFvz+rMjmDIdU0G9KgwWfynT4rEGJ
X-Gm-Gg: AZFdTZe0b/qMQFbylkhWBeGdYjANyTdeHaEnFwAE4NMSuaehhb2r+eG2q/BrcytqbGy
	BuhwiU1Vohs45qczz3zquWcHEaB+/Le3k/dA1+uCC7ybKYdGBMThC6bS0fDfFwzgN7eQ1ZyMDEq
	9jhutqB9g2U5N3nhuvd5kElcd1qSosTAEL/dHWaIPV9LMIbQtNBGj0Lq9H7dDjjscQHMXqmu1dH
	yKy2hOKjzk9fqaBymI1j1rEVvczfQCgpW/K6+mvUq6mKUKWM9snx1i6GvpN/gT6wn4iPOWEJWEH
	MgjRwvNaM/hGVzkW5wx6XkEw2t6Kbx6J+rdFk28AB+wxqgNRYRE0X/09Ya5CaGgu+tE2WHwy3R9
	UCA2Z3TxhuHJ+xDpgMcMCK/xRpctf4ImaF7HKbTgba0JodThEu5MNMQ90Fq3y3y/6mI7GXvwrTB
	S9St+bcqhzKKdAX7ZMAlHBQ1B3QdrLBwSvRDLRdfIHt69tFnF9/AZMWA3PMTulCoDASW+q9b/AO
	00ENV5Lmv7JLxAp5aSdff+CjvvAnkVS0TjeRzpoBi75/l3q21EBEr39Cq2unRpp46pWWPlTcjhK
	UpmrJV6yY01ojOhcyLOmdeYh7FCTpw==
X-Received: by 2002:a05:6512:1384:b0:5c1:7da5:7171 with SMTP id 2adb3069b0e04-5c1bc844a07mr10352910e87.56.1795980961531;
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [PATCH] serial: samsung: Handle clock enable errors in noirq resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Exynos5433 TM2 and TM2e, the audio UART gets its controller clock
from the audio CMU. If the CMU is runtime-suspended and runtime PM is
still disabled during noirq resume, preparing the clock can fail with
-EACCES. The S3C6400 resume callback ignores the error, attempts to
write the interrupt mask without acquiring the controller clock, and
releases an unacquired clock reference. The clock framework warns
when the enable or prepare count is zero.

Return the clock error before writing the interrupt mask. If enabling
a present baud clock fails, release the controller clock before
returning the error. The PM core reports the error and continues
system resume.

The drafting input was the source
review of the noirq clock failure. Verification included source
inspection of the clock paths, an ARM64 Exynos driver object build
with CONFIG_PM_SLEEP=y, checkpatch, and git diff --check. No runtime
or hardware reproduction was performed.

Fixes: a8a1781b8726 ("serial: samsung: enable clock before accessing interrupt mask resister")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e21..72018a1fbd87e 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -2103,14 +2103,24 @@ static int s3c24xx_serial_resume_noirq(struct device *dev)
 		switch (ourport->info->type) {
 		case TYPE_S3C6400: {
 			u32 uintm = 0xf;
+			int ret;
 
 			if (ourport->tx_enabled)
 				uintm &= ~S3C64XX_UINTM_TXD_MSK;
 			if (ourport->rx_enabled)
 				uintm &= ~S3C64XX_UINTM_RXD_MSK;
-			clk_prepare_enable(ourport->clk);
-			if (!IS_ERR(ourport->baudclk))
-				clk_prepare_enable(ourport->baudclk);
+
+			ret = clk_prepare_enable(ourport->clk);
+			if (ret)
+				return ret;
+			if (!IS_ERR(ourport->baudclk)) {
+				ret = clk_prepare_enable(ourport->baudclk);
+				if (ret) {
+					clk_disable_unprepare(ourport->clk);
+					return ret;
+				}
+			}
+
 			wr_regl(port, S3C64XX_UINTM, uintm);
 			if (!IS_ERR(ourport->baudclk))
 				clk_disable_unprepare(ourport->baudclk);
-- 
2.34.1
