Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935659;
	b=r99spnydbLH45qHUsgqXXNx+SFHfLdxUcpL7BujQFFVpCd533tkveaUSxwl+dXc5cn/P
	 UtvocXDDjxwrLvc+ht8tKFwimbv2Nao2LshLrbr7Rezp7rx8KK8QMzkaKq5CWudJOYpsH
	 U05Dwb8BpdjsEroNP/yseZfvompygfYpgO6tfwiBI2r16Ew6B+0yYos3HnCmBY08imcZg
	 6M9H1wJetvSCX41tLybE4Gcvx9W6uYqkTEaITLdQwMVEjsYS28YL3HS2YqnthuTZ0Z6Y+
	 nx+biDhxFHqAHuSjJnWgnh+csEbgKr0NIxoY8P6UDRKl4Vq/MCrqN0rIpPLzO6wsjLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
	b=V/D1NftZUiJs0psSdSVaXctaTFPRddIS3AMOltfqMHleaFv+tG2ACSlnP+2vBjd5Bw7B
	 mcOAnwIfTCPX/ypg+7a8tIL8djGrVQRFZvFeQlWrGoX8xHsJP5peRSjZ6ICwRgOtkw9i6
	 EFQFw98D1aSOPE9aHvBLbcG5uQSqzRAozCZXRH1KP0mMk7QSgpyjQ0hnijAYyuDvRw736
	 3PXRJH0nl3DMbYUB8KZBbn1PbZFDvwtVrZu7Ol1qxDKwuf/l7ekrzmhA3z3SOfE5/qU3N
	 BB3+GxTwpQnaB6vFt/CpB2h2mt9XWK7Rb8Msq6qZFBGRlp2jCSenBqWhAbp5faR17OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577F3606A338
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 20:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577F3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so332461c88.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935657; x=1797540457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=Sd7Q9Zc7lH3dUetsMT6t6cPjJ5n1NoUg+Gd5K9x9bmeILWy7/J3YI5M6le/7plhkDC
         4YKLRcc1wNWC7pmYAAT+j5MN9cWmIeRo1JPkuvvPL0BNLNh1EwyR8/XRNWZoZjloB3Tl
         jAaA/z8eravCjQ88JqdQ2zCt1f0rElFOwSV34Ej6VlTBqxyMX+AmCbxgzRNvbXmlX/qS
         WaNz5NPUEIU+B6U6VtaX5elc18GJa+bszCbFk70lWQo2acnZFk6K6+ureULnpW6f6qAu
         sLNytNOm2PR9OdKmMI9bcH6XSe49q/FkrfBEWrJSlTPRDc8Zu9Ilk98LOOv4KHHPuZzC
         dSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935657; x=1797540457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=FQubX/+J/33XlykJoCG89Y5wxLso+/Nped8OOTq3RdvONAP8hFy68tPgo8sYq0MtvZ
         rV2yBWaKu2TY7dTz03aGzV+jCIyhn01QvqxXyi4I6nd4QLHnnMOqtrVK/qPifElbI7dm
         ZUunhZwTz91eFprbelaxNTS3oQ2MyJBSrrWcP3Jz+CF6qZnlDGSX7GHUPFA0z39EEvzs
         SnWA1O6U2SrdKTuXm4ihGixra1Pj164Po//IPlox/rN0u/PYSf/Nhz1RhlXbCSV0OWp8
         dUVLut/dIKpPi8vcMpuRelIcU/tSkmnDitC2u2sr2UkGHW0I6BogRWQexjiBxIRGYxDf
         C06w==
X-Forwarded-Encrypted: i=1; AL+hErEH4fIDuathjvGh+JezKIhpzv8gXAKwkgUkkgTT2Q2M5sogJcEIdSFfdm8n4xNV45sF3PCdIpbpTnssNQf5iW/FIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZzDvCCVo7sslOcIZowMr5n9jffZtO9Erpf7KjX0lI8sST1DHZ
	pgJ7ei35SSQSzHEx+WLx90JOuISQzX2PN/yyyPBjCjgEon/8IHVoR9XQ
X-Gm-Gg: AZFdTZfa3laoDA2ZN1r3QqXzU+fmEn470aA1V5n3b8ZS5/tv4KvZay2o9AoRNtW1/ll
	tEJnS7tMYpaSL8GGU3gGk6n97kFMtxtCnkRdDLibyQH1yenLyUw/xsuZ8sdTTBuP/uukq3bYrXR
	djupWraen37lkV5bUsuARqhzZdZ9S9cs+J0V/sQbZ5qCf9p/uKGbJmDhDSv/sZcOarmdbd+HWnT
	wJPtz7MFZzzf6Xbc6PgnujArVTwUoJRNUc8LTneXA5zJDOKza5biYLkRTJbDvFPH8z80vz/WKm5
	IdkES7zXU7nR8pSSfTsUqg1O/D1gG85GsfrGk+DHePNWTTMr8KD3yvTKyAlS/5dgWL7krCrJcOJ
	annCaH0t7kdRjaKXu8vau52wtFlA89Em5nHf4b28y2i+y138ST8ag29/RUlYYHCWl3ucuqvRq7x
	5RI0v2t++GqICgTNT3Kg424bzlBS6gFmCd2hH0PxMUpL2ll8dge+SGh5S0qHiYci42DyeOJxJUu
	sSUMumG+r/jhwk4CA08d5MUM2SfS2oUZVIIQ6dYAvuCVZsWT9Lemb/hWwPngGgzmFCKliQZvsth
	L+G9xkFnRMumDoIsvxA7xgA8pI9pqy5+IcKYe/DH0p2Wd7bKLw==
X-Received: by 2002:a05:7300:a49a:b0:387:492c:9c69 with SMTP id 5a478bee46e88-389e36a24f9mr300765eec.36.1796935657124;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from localhost.localdomain ([205.254.168.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm193185c88.9.2026.12.10.12.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:36 -0800 (PST)
From: sindhukapuganti@gmail.com
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sindhu Kapuganti <sindhukapuganti@gmail.com>
Subject: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Date: Fri, 11 Dec 2026 02:17:18 +0530
Message-Id: <20261210204718.290615-1-sindhukapuganti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: sindhu Kapuganti <sindhukapuganti@gmail.com>

The clock name is generated using sprintf() with a u8
clock index. The existing buffer size may be insufficient
for clock indices requiring multiple decimal digits.

Increase the buffer size to accommodate the maximum
formatted clock name, including the null terminator.

Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e2..2578924680b4 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
  *
  */
 
-#define MAX_CLK_NAME_LENGTH 15
+#define MAX_CLK_NAME_LENGTH 17
 
 static inline u8 s3c24xx_serial_getsource(struct uart_port *port)
 {
-- 
2.34.1

