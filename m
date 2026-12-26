Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304339;
	b=VpEVuCSfZk4qtjWw+wzHDRbcA93ZRWhkL8M0L1B6hH6auFsoAvJXIfCdzLknf3Ef4xbL
	 hyQ9la15hvWksm2AE8GvQVbp/saj2T68EOJdca/cfPgwY/JRSIZIbrW3YxvScjnpWrF1C
	 mphNWBDg6QStujBuCczY+8REFk+CnDUS7CA5JcVTiJbhdBzlpVZBkI7xrrGGUY3i9I2lo
	 yGf85iSRFCbOo67emH2KOUdGyRN7nn2Ht5AXMPZtfd0ptM3QcNd6FusTOrPXZOFVZzYTf
	 NH8ksWGbmJWDO1Kb3MK+ukhhwKcN/X2qkQjjtuN0KLJnO+nfFixSOcgCLzj0D4KkbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
	b=zGp5nr/o1bsPBJxN4tBhiKhaPKWujAedSq5fQe1KbLPb5ww6cY/zf2hG9Ty0fZaY16Oe
	 f2/LKol6GhaU1eJzF0wvOAy4ZdGVbjPpe5i4ANl3iZpABNSJ8ON60CaxuYj+jemKHFOHa
	 rJ6fuWUUPvOqNvL01X+N4V/oIlFRqVNMN/Rh2LVvaFZzZYqh5aUi9Adz33mOOyOtKAOPA
	 Wr11T4bLjfhlT42qdcfUaeIsG7YBWvgEvxYR0v0dd2Hq6ljLi0QyO1Lr1PYoUH1rQxKRg
	 hQOgf0M9bbIZ4+h4bwX05BLVBDT/rq3BCckziCMVKWAbBuFTgF0/htZaxsfrLF8Aw1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EC3606A33E
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EC3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91f0274f88cso53201496d6.0
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304338; x=1798909138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=DXoLeNgVhE4zrMdWzlr5DERvhIjpNgfXbDW5G3AHm5Vas8ZAwczMBbcK+xw5slCS+n
         ckeyfOLwb4VcIqIqigVrOvbLOnfRHjGCYIuZMbb+WI+aV9111kddZMJts4sAFPLpIUEj
         S/ONYf2+oTUc45TKfk9+U/OjKLkiN62c3EXrCkXWfzOrv0VJNcvSR6L3gWvcxHamkTt2
         6HRaCjeKKwZB3Eypqnhlieji7KS2GDKffRgmZa4UpJrEZ7ZMcUUdfN4HdQGCYo897qpA
         oL2iiQRj+z/CYPjvNWPYQsiJ21AFHxchQF/s28zajNavKMlF7j0IPUqilKmOq6YaJz+3
         yJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304338; x=1798909138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=u0IeEEik0WCPRhP3yuVvlDqHyfSO/nLcZrLZnpQjfzxUpCLRCfAqQ0Lho75GFA9CDg
         F21OhuAC7RTuFmOYw0c2Q9CJGH3pKuUNyhtIhz5ijEisC58x+oBS67dgMuUaBASF+ugB
         Cd99QB4KWFdjhMlqr+cwr5d6vKbjdLZjbU1zD8V3RKdDG9na8VXsE+Pb/zXGXlr7H3Sh
         0eHLI1mcoG+9ZAzlZKEf73Ti15VOxBq70BsDkAtMEWpBteURSGDwD7FQbEvR9DQKm+Pl
         p1xy8Bl/LMglRjwbJxLt6YTE6T7xylxL+CuDTsFMV0SWLYFFoqakoMQnNzt7aXcXQoIy
         JzHQ==
X-Forwarded-Encrypted: i=1; AL+hErEO+Zp+oGrT7MUetXmpUhEW4Jaqmv43547mDF3nFgLqRCrFxk4YNTJqn2+KFLfbVfiAprUmcRz4MKfiEsEPp9BVsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEN6Q7wSrTi1cVOi5GmbBE3fBt41NcyfA8+VZyZBmequZQJVgdA
	CkjsnVB3k0C+vwmdOTetAclaybwFNY7sg+BYppgEwslPmC3AfE3eRKd+
X-Gm-Gg: AZFdTZcZOAps14eUbvsRbChNAqVeYC2UEvf4u+9U89GgPrAT47rZPl35WVwGbv+GVAa
	lMg1GUtcSKDrucGrfdqGxMJ+pgztfUnGlZBBCJHIPso5V1acEEDWiuDs6FB28/qJ8VBN2/u4wov
	nn6lZsQA2B9UUOUQayh4CRb3U8IAvBOzfEz5DA7s2kdKSJa8sznACj2V1ZtqQ98Dh6pKoqZxSZq
	bP+CZ+hBJVONDTVE4Kp0ml5h3QsNyzNoYd/w5CEhIJMgD4uuyRavDBOlk/ZOUMGrVPxN7EnDNgv
	G3MGOsZAXOeWo89fSt8BgvWbO11p55IdH2enbpCgeR41YNeMLqbO9QQ8jfaU2juxN+KWzT8t/N7
	Lp3pIhXq2AeO8WtP9Nmr86PAj7Aw342huatwXR2PuGmbKjyIzCzo6MT+UZb5mNncqme4397HiCl
	YihHMOxJ2wpZ3PyNbSC7rNmIpH1PQrAJR1SCnZoVH696zoYNby1e/jJ7ySwDXJ98gA5XBtZt6uF
	oFK11XIXRKQb/Q1mX1GcxfdfcflOKg914KBj1c04GjWMY9FNqTRjMdAdV/Bezdug4JNd4+jf2h1
	0nfr0qIp2CzMagjkNjENFo3NxL0BsPyQ5ttEEFzrzCYsUeBfBBDYwVnRSOrI1bpDnjQYwMxD79f
	5xOA8n4f6YNgV08muJ8Mj/mDrqFn16mIL44z8bjX+R2uYlbDItcLxlDxuuNz8BXOB9e01F5g8bG
	B/vjJ31B+PZj9lR7M5kpNqenhIXE4YZWaEqdpKOfG113wD8ITZ7Po9JA==
X-Received: by 2002:a05:6214:29c6:b0:926:4dda:417e with SMTP id 6a1803df08f44-9264dda5030mr238211286d6.30.1798304337695;
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 4/5] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Sat, 26 Dec 2026 11:58:40 -0500
Message-ID: <20261226165841.95848-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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
gpn banks of zumapro are numbered from EINT 192, so enable_irq_wake() on
one of them would read and write past the end of the array. No driver does
this today.

Check the index before using it. Return success for an EINT without a mask
bit, because the missing bit does not stop it from waking the system.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 5e75564861f4..b403b5b598a3 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -423,6 +423,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers cannot be gated, but still wake */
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

