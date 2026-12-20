Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805118;
	b=y8dMQmRihJkztupfrvHRnW80i7q8RhrBLWdY/0x9NQ0b+RKvvDogKSj8p39z+1Is33G4
	 4JX78DVcCKlXb7A/gW4/BaB4aoCV269lXoMwCTkZ/16k4+qjG7RgmgyfuKUzzwSHlAn3C
	 28j7vpENHmgP4KPJ3THnkEma4XGhPpnPMy1R9znJ2QrCfYWECwHUqQm511f0JnD24DJpi
	 Zddpz0qclPqrqG3ci2xNCuv7ecsB3dD5+C2VmpSWZHB0tmlNjdtLAc4f1mfUPtQGUBKNR
	 cTzP/IDWpEeRTWMkCu4ZxucBE5aguZh3OnzK3DcAP4ViP1HNVQwyDdqt9WBaaTJ8KZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
	b=QfxlGPjkKB4oBoULq7mNNMWjH8fc3Jdx7YJKV5RQ/AUM7t3GN6e0n8Cu5JzvRqstMF7y
	 xMUhZexYpSDJInS/QD93WapIecNmqzZZ0jlSutGk8sWIyjsWOeXOAkJX9eM/74VLWaYGt
	 vlv/1ovuOYGzWbFUV46Q22JC3TtX8PrSBjeqsN7tXJnDzm59Y6lM5wMH9I/eQQtIwoJpa
	 ZiNWzD3oGjoFU4FFbeUhOuphp4CCK4JSxBdXhwFmTfrYAAChBfCbYkaYkLZ2SlgCxHzVF
	 FjzZUxlRYaOh9loP2Dv/naBUxFWH+o1NuUTGRKAEv9O/mkJNbs9aP4F4U9wp7cf5T2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95465606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 20 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95465606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d28f75d62so507377766b.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 20 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797805116; x=1798409916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=yZIr8Uu271O+K4lObxS17eYUNZf2knLjkSnTz3XHsYwK7FoczMQoKtTJ2Wh0gz/deB
         4w2IzEzvekcto2taJT7IHjja6hBxMP3VA3NH2/poYucCpx0KSAYCuwWmv871HL1WOJja
         oImkepOoJMU29C7WC8tTOR9oUqyeu6643uNn2+XTgUnXL5iCP5R4ZxzV/nwwBdkpXYch
         U3kigTE6DWEqHB5BfAKyxcCTBWGKQJ15vT58NbFbim3zWmOCUBxCbVZgX6SaraEswFDm
         8VCRsJijr40qmddQVGEabGO3bo41Nz+nYE9byNUqxDsG6dKihaczpxkTKvJ7qiU6MRCv
         EQMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797805116; x=1798409916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=0dG+2It4BQZlRYK4SLpGucyyTNdxIKWkvMjQZOPPFji2nAjLquU4xNHZZTHzJsHgu2
         TdEbkR0/AmyxRPTaxQlX9ayqx7Yu/3ABQTsZw+vWF1wBViVqtdJDz+re8WXI0FSfQx1I
         JKSGgKoHCHjmhP0NTjb4rbXrpN6zElrjqa0tL6OL3iS1YELlLfNbGTVCGBOnx61E27K9
         TcDgz1uFhFQ7RxSikX1VseR94R5dSgR4IcW7BIm1S4tlcnThETTrZw+6mxVAepOSYDCY
         vcNy2jp+A+BUdflwmLQH33ZSXU+HjAFOTO6YnP8/c0h557VOeX37uYRuWEUu/gDBOdZk
         T32Q==
X-Forwarded-Encrypted: i=1; AL+hErEtnO4pFMHnSWWWoMM4o2cUQtbq+i9XtOXhn9sbQNSdRfzObvku6X4zJjDBeK7okoRk68FPZizHnDrg7agIQx4WQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZraFNqpjlf12U8cDpffwvidpVWNcg2lPVlo8Li4gxcFGonpXR
	EYVz5yv3tUQJkltUC4gsJg+2fx0/9mOZBaS1KL7U37CohPKuiGYBsW1/
X-Gm-Gg: AZFdTZfHQQ/0rJTmkfWih8VJ7JaP/bZAvN773/YeyazBiSQX1lOlnQjiC38yk+Vwh3j
	NV4xttLxn4xkgwt0rbkXl3OZmdko0+f6iWCSJW4CFNqBN2w4mjcPglaQ+lF7YbTmYDRSEmv4sk6
	xfuapMNJTKX6AEnhEjmxvHxAUkuBr7itkV7/BNKaGNLqpNLOKvIrr6Tckz/e5tslvoI6uKJUbpD
	p/xwjlJQv15NLQYR5Mn1ZB9ebn6luh9DiYeCAkGxid5t6KPCfSKVWMNbeBp71IF/G6rvfPW1r9i
	MDGq95vyu5gtOIxQ6l/H7eTDvmdTjhrDZyPjQPsvpZTvXBDlKZ6V2qbmBG4AXcS779XdnTet01B
	f4wzTbbkcQJT0IFP9Cok9HazbZHwbse+qwSunUdw4k932rZ1nOAuz80kihvoRrl16bzSw+r89zp
	tqv8l4Jzj5EyH4RGv0vwEOJ5A+6a8PlDlQN/BWFy3P2aZG1tIjhjK84nHZ2Xf4AwKlY2rrezzj1
	TBtnQucDi/6Fb+64z4FXlFaoIINHU+i9fbhmHnqvQVJvFoX+x6VyuENTt3Fkn2jPEw852+1yvld
	jaRIeUbUPAonMPc5JmAp05srhLRwPKvY7+LdZZfWRISPO760TA==
X-Received: by 2002:a17:906:c108:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c599c6558femr302714366b.12.1797805115840;
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
Received: from debian13.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm131650766b.62.2026.12.20.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: ukleinek@kernel.org,
	krzk@kernel.org
Cc: alim.akhtar@samsung.com,
	peter.griffin@linaro.org,
	linux-pwm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: samsung: keep the output running after a polarity change
Date: Sun, 20 Dec 2026 23:17:14 +0100
Message-ID: <20261220221714.982616-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pwm_samsung_apply() stops a running channel before it changes the
polarity, but then decides whether to start it again by the old state,
pwm->state.enabled, which still says that it runs. So the counter stays
stopped while the PWM core reports the PWM as enabled, and the output
holds a constant level until the PWM is disabled and enabled again.

Start the channel when it was stopped for the polarity change.

$An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
of this kind; OpenWrt carries the support for them. With the output
running, writing "inversed" or "normal" to polarity in sysfs left the
auto-reload bit in TCON clear and the counter (TCNTO) standing still,
while sysfs still reported the PWM as enabled. With this patch the
counter keeps running after each change of polarity. I have no Exynos
board to test it on.

 drivers/pwm/pwm-samsung.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
index a30bd7c305ee..da76774ffa6d 100644
--- a/drivers/pwm/pwm-samsung.c
+++ b/drivers/pwm/pwm-samsung.c
@@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (err)
 		return err;
 
-	if (!pwm->state.enabled)
+	if (!enabled)
 		err = pwm_samsung_enable(chip, pwm);
 
 	return err;
-- 
2.47.3

