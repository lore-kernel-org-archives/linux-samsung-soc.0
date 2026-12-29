Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575999;
	b=ET01m2moCQGWy+eZAL1l6ef0JUhLxiTXXWlqiV6jrRJq8MO4KqcdDVMXUWaODSfg01+X
	 rKILteP3JUnqHoqHlOiyMrPbmYApyzJB+LByi3a8/2nr/jatmcx5lAOaX4UYI+ksEGaMu
	 yRQKnf0WgtIsQ7e9kd1C2Z3qC4/jvOeF/CfL2R/NGSUDsXSYEyTY5OfRtDLnTm6zMzff5
	 q5zEHf9Z0pAdcCxIOr2d+b2Ee15hELC0kmGzs8ge7xuWmt2nGoK7wo833LPGW0eDKy/c/
	 17lHvUHqYjF4DgMk4/IEwQXTexzRIoGoVs99JqIvy6zyJpTgtFnOBQcuiOmZYMccyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
	b=S8WALnGJHeK7gnKM3OL5FOFaxneLDKrBvWROmr9CiRD4VNR7BU2UhD6j/99zpo6KmL2o
	 bKteSSZ1aJbBRUxtu7m46A3lqRbHHBObWPzrG3c0vlDdlIZur+ZgOTEU2Xa5CKlzwqVV4
	 DLo0k0ojqlA2XT2LrYLWQYwscouqkymnN2pImFAvvKvj6qWHyJmxrlrR63LpdktoVXiXi
	 f+4spOBQtlzoxDfzhEyUkRec0JXMbHe6q9Ry+RjIBrkPF12OLExTIyWwuiw8OAWaaLSrx
	 mrqGMQfrxPBElZkfEQrDw/k8kmCxMaK0x6lBZQ4fYGCT+XxcTcdGrxamDjvqd6Ai4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03350606A690
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03350606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f5dd35dd8so64387601cf.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575997; x=1799180797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=P5YrLmj98U7ybp/Jq9cweoRbwPw6jD1AOKDlnQ6VmbYuhyjtsUhP+lW3bZtxcvLrAN
         Om4Vz7vWLtkn7iJSoSPHHNf6HegMf5LZic6aBg3ABICmBHOCmC4ApHiPqKvuCkM1zgz2
         TSDNwQVuutocpCX4rE68HrbGb7coJOnMr0+UKIvtlkb6Wg4iqf34Xv5rKDrL23rpkfb/
         YjIMh+4nR12zzqHhZUqwKjBZvaHXCVRofxe3tLXeYwwhhTs+6gGcmF0M8lNr5vvdjRus
         He3VTR6eSUoTVnAE4uSscMX28lRZpSsPDPapWPuxYCH6V7WjIVp3J58l88YNs3ffxJcU
         tc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575997; x=1799180797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=GNybkgZuTdBTiZqYXVc3m07ckSGWaOKhzu1sUZmxGFq6o+G48G5Ds+mKuhhkpCleXq
         luU30NG93tf4Y0hyE3GZRUfZLfgkh/BeeKRCwhzanuBObbWg3Krx69iMRV1bUvUbxNba
         j1g/ZRP81tWUTAw0tWQU9cfNX7shjDxsQiPH6Evb1PbWOlGO3RC4e2Eael2mtPtLG1eB
         I3EwrrrGJLkBuMafopNyY8pXAGQjZQQ3inpMpw8NR2sCJfPZxHW5K53WDlRUCVqdGg8v
         boun1NBFwjzPtCyaauSoyU/7nXuEyNtYlWhnSyxpRJBvFvqgKKUexd0ctsRRz95SN063
         pFOA==
X-Forwarded-Encrypted: i=1; AL+hErGw1DyM0a+nARaL8i+q2+MXL6KwONcWjv/BBukuGkLU5fACr/32wBGUcG4waYb4/qNNSfnfLs2NeMx07bCLC82Keg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG82uBUVFOqN/A1JaXr7yQxIyN+/TaFCS7XZf7CMGl8L9NNgjiO
	6ueCsSe7Lfo1ub2MJSrX0fCMH/WF01G/HNRJJXq+CmH72IojBWkkJsMY
X-Gm-Gg: AZFdTZeqLY3FrMr7o51pdsrGBaHPxQAOSZkdDC+ekQw3pMiQTYOiyMcvTRXJ9ZXuvSu
	GQ7iUKTs/iLsRU95SuS6Tp+H61Flu/tisNTiMR23NzBcUA1C6YkrLJvzeZ+t28pcuJEdOXmfCkK
	uxI8uaSOu7cpHB4Jh8xv5Db1fOW+aaigdQNPzlgm8xZSUfYcVwL1TrVWRuCI39IsO+p55JF2xBu
	mrlpOWLizL734vE1qaiKWKqNWe63Rtfxa5PoCZASjI7XiDJxmjcd3zKLo4G7qYVe9Sx7EqdFP3l
	BYpFrt//AFCoiGonzR7HtHkjM9ThJ3667iTCd6dkquAB/j6qykUmccyEqZ73sm9dE8j3iMBxTE5
	GPz+8UNELvGQx7IGZ3wDHov5erSJ9v8FU6K784ap0AuJnVZrbmi4CW5vO2lbsDkjlAE3biJnIPl
	KMwXsnfdSXVbZVMQnaMNUD0S47Hmo/upyC0CQQ9357lBzI0QQq7RD39moMMeJJRuoIcQqXCYcmt
	aa15d1/Dc0czseCoRiPWJcWpwvLyrK2kPLTtDQKpDafQ3lq+3gy+TzdUhaW2kqWuo+A7TaT905l
	go/uOVn754Dvc9XgM0iiuZxcgFELPNDtjQ6SWJWAqZ0rBliLgyj3wsvcxMqASfjOSdgZaJEri49
	6pIZWDBd7FHKULFFSzBJNRfYZLJkiZQzU2NAvG2VwS6ntK6x4HsB8QK+xEz+7
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id d75a77b69052e-5608f46b2d3mr385996781cf.32.1798575997105;
        Tue, 29 Dec 2026 12:26:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:36 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 4/6] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Tue, 29 Dec 2026 15:26:25 -0500
Message-ID: <20261229202627.735341-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of gs301 and gs401 are numbered from EINT 192, so
enable_irq_wake() on one of them would read and write past the end of the
array. No driver does this today.

Check the index before using it. Return success for an EINT without a mask
bit, as the vendor driver does, because there is nothing to program.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 03dbce29104f..61ecd2aac25a 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -422,6 +422,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers have no mask bit */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0

