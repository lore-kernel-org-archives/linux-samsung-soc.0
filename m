Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683366;
	b=fo59R8PNrgjMv8PHrTzuI9gqjpBptm7VcvMpgEcdnc0JpNz8nN48Wbsn4fShNqd7R2kd
	 sG+vCQ2+Zqih98xO3rd3NSku+Dk8n4doTlOp/qHTktXulLKdGabPtjKCdSFtWF00d1cfI
	 CVcBQWn8hwRjLDrrazH+crX8BZk8YKD52RiG9XbxBU6G1yS1IQAHl25+AKfaCx9hrpG2H
	 nCFkpfVWmJ8ei0NlXtvGqeK/LPhyBSJ1jIxnE2yGbxRmz2UW+MoL4/tAUmjqGbg/6bEiX
	 HvkGX0pNGYv/uOF8Dyn2kDf71X3iw276hiclpi+4GwGdQWrDAtQoqY7M1b45BKm1Tyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
	b=YprNmcWqNpEpVvFZ8hKLN5kBWxWSgHIIcqDRAlCmAddDZSLhrdF2Lkkx33VgJ+roYRh1
	 Wp2h02WxpbL+1dC+7mQHX1cMrUSEK7heghHMBm+4maiLkUhxmAtVk4U7e/Tl0WysUyw21
	 fwijwWAw13C9BCtf9tKvtXB/SoxclVSzOdPNyCKh7UDjyQgUPeR2X8bIzB/VAecBUi+ek
	 zFqnbYCNk6eZ7BPso75djyOx7H9aZMS0UVhpn0FQtZDhvbPEtRUFvK66AYJiuxx2GWPzg
	 Fncb/c55a4yHnN/YGtvPxSIB5Qj8LedyHmJa3YKsj3nxi8c5DO9eoJC7tB2BNn+0Ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0674D606A693
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 02:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0674D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5607159eb85so94457711cf.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 18:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683364; x=1799288164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FHcVT5lpu4NSAVicPH/JhxIgZtmEOtufFgfy5E0/8iGfMyl4vRBB+9I/VmJ0bvtyVh
         q4MysOQDM7/E00kWaerXrevg9/HcpcuEM7jgtR+dWgKFhwSOhb5VPbsNtSoxrZGtmj+d
         AbA6XDjtR7rC45dTlhEaKFOx76/oS7IQO2wZ8dCsRP/DCfLSQWFKFHt6rhUnVd/9fOQB
         opoQYqpHHSU/YabZ0GJSoSXfBTvkUVKZRW/IIytoaRdvJ6Y4UKYa6i8DCyj7M6thfs7S
         BkOTZsu8ERAMDMUz97J2y0DjDpfGJOXEme6/368kHObcpsoJiTAw7EpRtwOoNSh003wb
         vrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683364; x=1799288164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=MVuqS3HqmL6Aqll8307dFg5bcH8doiI48DH3OyQ/aAmsjdb3YDWO/9NJnKz4oqxwNp
         8yALddgRk7awm8AQvHKhhMiwmd91Fg1TFVpHvU1byNgLPJtzFPqOjHZ2Nzkc/DlvQJkW
         u2SH0uldDcQRI3zQf8kz2edkMaCfvGECQfuaxH2l900nAK51Ih5HGR/cKVTEh4Nuakal
         pPUWsNEa1OcSREU1jbkf84oN0jqnbUzFZ+n05c9GuMMJuNp17uKP4U0aMiz711qNWMcg
         ctxHoLVd2ZpF88WEBFQKxbcU8nac+euCTfAD48M9KRKBY25cjN5zwfijq13rZo1KsDvE
         n5sg==
X-Forwarded-Encrypted: i=1; AL+hErFbBtvBfQ2xHzu7X9Jk3JG+rA0lema51TX7xy1wJ7k3XZDuXU6HKx23BTE2aWGpKuanHM5e69ekPwfvLZpOJwsGKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwzI+NYtnedR/DDbW5HOMejarBLuiel/IY6CfCgbuVGboRwSJD
	q72qlQxQPijCAG1B4rYHl5JRVtyAooUV07oGn2dUNk7wBVBxGwRMHK6H
X-Gm-Gg: AZFdTZci+jETMz0D2hrAq/mERUk395YcAayOvWJloEJ0msIslw3KqQY6Sb+jIZHf19F
	Tc0Kz1SFsslwe/J9i3NQOEdG8/cppvMgjTGvyrffwXSxDYidqZO5Vev/y0425PrtpgaIYYePNFA
	kAda+Omt7zDL7gF43UzQiylem+0QHaqTUAHx0Kqnx5K//EXmijK39sR9KgOgEurkrWzKr7AmB5S
	te59pi5SKIxFZuAbWkJawYG/13zYW2Z18pPULsHgzSgVdtBnf2V1o113WLkDuFhynLr2XiqEfil
	QsZJMIfWSMx/E9Fd4XClR273yHOnjDAPdNC5Z0yiBq+e2t4wkDh9Sfs0gS/9bQtbbhg23UUIMBz
	6sth7vdVJLG9UJrV2iiZ24aUzE812umNA6anTZnC/s9F5eW59tGp3JgFvNdyIc8xtoDIu6rfRNn
	MXCRM9Zso2LSAcBANBr43E8JWmpTAm8s79VS0p148B29es/EitxZfVeuso5hBF3Z+B02/iLml5M
	SCJvPrEcgvf9lxmIRN5yJ7aGVLvZ0p78FPYcXp3bRq0Xoe5AZ50BNX6Z9XHpuhxz2XPvlABzcn+
	TJSsfZgYQKYsLx4d0oau7WB578bcIfAMTyU6Z9lcM4XeVenUgoooH1pj6JPZ+H8Uf8HI0rLjc/0
	h3/swGhaAC/xAf4rVAYTQi3NNlkvkrXe0wNrx0qXEaP8xLb+U+X1s0qnirh5y
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr488047151cf.23.1798683364047;
        Wed, 30 Dec 2026 18:16:04 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:03 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] MAINTAINERS: Add an entry for the Exynos modem power sequencing driver
Date: Wed, 30 Dec 2026 21:15:50 -0500
Message-ID: <20261231021553.365721-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

Add an entry for the power sequencing driver of the Exynos Modems 5300 and
5400, and for the bindings of the modem PMU and the S5910 clock buffer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..ea193d22d96b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25323,6 +25323,16 @@ F:	Documentation/devicetree/bindings/mailbox/google,gs101-mbox.yaml
 F:	drivers/mailbox/exynos-mailbox.c
 F:	include/linux/mailbox/exynos-message.h
 
+SAMSUNG EXYNOS MODEM POWER SEQUENCING DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-pm@vger.kernel.org
+L:	linux-samsung-soc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/samsung,s5910.yaml
+F:	Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
+F:	drivers/power/sequencing/pwrseq-samsung-s5300.c
+
 SAMSUNG EXYNOS TRUE RANDOM NUMBER GENERATOR (TRNG) DRIVER
 M:	Łukasz Stelmach <l.stelmach@samsung.com>
 L:	linux-samsung-soc@vger.kernel.org
-- 
2.98.0

