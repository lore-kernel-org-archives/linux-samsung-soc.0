Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374821;
	b=l0SlFnx03vdSRTqkVRlLyImI9fd2OenQiE2QPaGk4Wph62VhMVTv5ex3kTVg9GRJgbCJ
	 CABDCIv4Vck+TrDLU3QrEm7KWlx+w5B4+WdEkY/4x0fEqZpsh0x2UY6Ihzc7aSrq7ALJ4
	 rvC6kbzVLgQZcj0LH22RtnjQccc0Kl0KKq9JMty7iW9nJfq91ES0duacCa0QxHrFhKMnf
	 EFx3XpiMt50pdSPDr3Ubh6tCDKeAikWcS7uSS123Fx+iO+H23uR7HCOLDgKKpudgqHvw6
	 LFdLizw74oY71iIxVJKq8HqDVEFa7azqK2ERjR186wqwtw+lnnr0991twjRBPYNatfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
	b=Z3fCIkmcX1aMiISm95N21aw7BY/2VoiSdXj5RzhL3VNDZdixq6teJk5yGtIJ3ZSbkck6
	 eyX69pWMz2zeIUVB1k/dH/IzX3oMumkYtC+IClEPQf8Ql2FTfDdrWDBMopxj6SOulDqPq
	 FH0uUjRrJSbuAUWAuBdpXPb2ulEfRUXJs2EWar1m7MLzszJIqJXpp5Y9027QAMSWdqxVz
	 nnAUI/rAF3sec90PFt2nlxPaqi39w/DiVYS+j8i8mFhd6dUC209GluANTfRY5dLzCT6Fa
	 EYAEGy4iqPEgJ/6pJKgrVekbPgfKqpPfTnQw3OACAIld7ELWLCyMolDFAj8tx8Pd0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF108606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 12:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF108606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so3826255f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 04:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374819; x=1798979619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=l+Gky16uLDSybTTAf5T4A4/l0QdBjjmQRTnTNt7XU+O+jp50kcIxxGtejFVMRse/ba
         /dE2CCxT8RMNeQK9+KjTp0gdfU+ZqzZcKZU8+BF3q1x6lb5CZqJCWbJZ5L6pB06wZRxh
         Ucsg5CERGmGj0ayymYdv01Xxo4isH03rgNPXM7MYjMAyK8lvdXcwT0EzwwIHHFHTKhn1
         wmIMPdWqncrQP3KOkZr7xgVaczY/vOnbhrydGfFMs1sySJ8CFkPFIS1Zd25ZvcIcgHUi
         zohevob+AQcMQR0nRd/u8Ko+anTzO0FTv52q6N4eLwPvivePjCHmLSkjGnqYwcSBUSbU
         wJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374819; x=1798979619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=CiuWBr6f+gl5LA61QBgKfEFScCxFQCkI7SOLCcEL4qBbhSmZAD6evobNL49EFaHQcU
         Y8jNQ0B2xMfxOWUQylgWj59vIYKKFe4iyU02SJk9uDQ/a4Li5jo7UmbOj0hZSc7MbsWY
         m6Nvz+0ksO5y7mBsvbVe2bho6oMDz4IVSKYFE4DonUPW5+pmI8fdsef2O+kORiidnucF
         C7ZUPOR51sEKesJ/mmLA2UlfbHshlonMJOMO1pwFG/UQy3O5Y5ku78vkZGdsnwQ/aVNg
         9R9WNj3szxGRCQ2B1oChejJeC6FMdxs0rYd8hmHDVVnzw8JqAw/qcHAp1nWb9q3NpEOS
         cxEA==
X-Forwarded-Encrypted: i=1; AL+hErEtKJE/lL2EY4kI6iMhFRMR5se50dLV+pEt4Lo7ZZcBtax8o23DjU3DEtKrxKtA/KiNRmn3NbH0+8YTukiGB45o5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5Qh7sWXfxCUb6tXo+CBPXrpnMOki/5XtO3ipwTNRw6TGlnnd
	p5xggG0FI98TtS2/UyOZ+dksP7lSEMDwNixpSd7qO8OzPpOHXFOF/2KL
X-Gm-Gg: AZFdTZfxSt0vggTXZIwN5W3p5ZTm1RYJbCTJGshLqVKAWxVYF2O4ucfy9wgGQVXX+Bw
	fTPJOmwQtnCxswVajXjwE30t/HcHy9v1+EmDQUQgCsMWxoo1Uxb2tQoKsRzI25j6z7/swlKG18D
	SOpURmJIKjqv7/rzRjvrRaBs/+h/c5o5NnCLS3em/0qEx0alxxWsGPsuiweXcADLoGjp0TniUvt
	q/NCIxTTQ/kExOO6Fr2yuAnUIGn8Ki9F5jXl+57gThANJj5utcGqiCNY8TOx5RU3LVcy66tRbxB
	2QavTHW3vTgX7iDqMaEp/Rhm4R7M8qrp4oNTXPckPcVJLqCdnXrZ0p0/if1o/HRH+5PtOkN/kfa
	Hu7tOIZxDpUPRg/eTzMta2sjkSwcEartF/qePGyMuR1vntjKKg0aSMBTqlhGDIyn4ERsRVIZFg2
	RkqhTFizKBn43ythwOKiyCfGXV4dyOWBo5szv13MbPs4qXGhvQaujdJU1+Le0NU1tZT3Dd1hjWM
	0hNojaMzPuwLR/kfhg9xG/BJqghsvP+6PfENxEKILeeVg/IeCwgWIjm5CXKsPRPud0OlpvIieXo
	KNuhxk+UoUwr5QMm+EL2A7BqmYm7amiEcGEiP0nOTwKh9lQaVnDvhr9sS6+W20JtTfhERx1xiIJ
	iNSqR4P+r6GkkE0y+
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr26028336f8f.11.1798374819139;
        Sun, 27 Dec 2026 04:33:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.80.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36183308f8f.33.2026.12.27.04.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:33:38 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Date: Sun, 27 Dec 2026 12:33:17 +0000
Message-ID: <20261227123318.615-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
The controller has already switched to the new rate at that point, and
the download of its firmware stalls.

Raise the limit to 4 Mbaud. The UART is clocked at 200 MHz on this SoC,
for which the driver already computes an exact divisor (UBRDIV 2,
UFRACVAL 2). The value is only an upper limit, ports that use lower
rates are not affected.

The limit was found and this patch and its text were prepared with the help
of an AI coding assistant (Claude). The test below was done on the phone.

Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
---
Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
v7.4 has the same code here. Not tested on other SoCs.

A 4 Mbaud limit was proposed in 2012 and not applied:
https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html

 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f..285e2b9 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 	 * Ask the core to calculate the divisor for us.
 	 */
 
-	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
+	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
 	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
 	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
 		quot = port->custom_divisor;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
