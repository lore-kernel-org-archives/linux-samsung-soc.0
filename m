Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815747;
	b=NhgcNuS/bS59Xr/IGrn1c0f0PnuKFZejtR8FnN0rq2veIpcc/kGlGJxaW08lBwpqVBEC
	 79q0MIE1jbuyZHvXgliahuuc2HMN7U5pUaHYo6rjKj8xCQdIIyqZB62UI7qHs8cFGBcMq
	 pjdx7cWMEhd2+S3j/7LDn9QtsTsLylsNc599Gmut+qD+GQ0Fu2Lt0Jc09IRLVVvd46w3P
	 ZfS4EKrZtjt+6rbm0WDt93IwRxrZ3YAPWjIF3EpqP6xuhBgK2bINW+sjmkeKoqcL28xrM
	 q4SgdjEWuVdHmJgxY0isy/qL3CJh5k4xgo8azLtFFfDlOULqTc+/sJGAdURMZfJJ7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
	b=tYS1ayWdZqYwTevimtkMMV0fwXSZiNH7fzG8m60sEl6xbjvMlZ4YIsGUSVNtwgCH2inh
	 0IXS6TaKtPpOvv4gQfn6odKaTPyUxlDUzohpSufnZwdjqxou1hjnqd1OGfPjvJftFbSCG
	 FihvbEEmieNuVze3hxzbYEvPX9Pmz+/Jut/fc2Yx2ITS1Vfg1mz5oD9ohatJCFHd7eMag
	 cTWsJRNrIDrUlRkQRFLcrk8yVNpBuMB2GRt5dLsEvCtotaT3/qPBnlTvTUes7AKjyCppU
	 DQRBghtg6vdUxCjSU1SD/M4O4bo+4+tDzIRwjWWqDUKJ18c0MWaWlwG+QqEbBNG0ZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD72606A68E
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD72606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso109507266b.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815746; x=1797420546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=RbRwXnihI4di3/tzc4vPSjko/YvbtWX+lIh0ozaL2zBgRN9EzTLOy8PpwmQOz1mMnc
         adfeBlEianepveHNOOI010p8f/WRpwrPrHEpLrVNY0bh91a1z0b4Q/B/hgcxFXVyy6E0
         SP3ttEX5+i/K/Zqx2MjFs5jqhbDZ/MRNO7/LCJh9Bzqk5S9SMKGImyh9gU6Jr7W8H5Q9
         5MQhQuXSiu8+VE9MhAIvpsGlFfgupffgbjYiYdFZzk6F5ARRnE8Wbqe6bQbs+lDvl01W
         xVs2oe+0ycxTXSxDuQ0gm3lOfL5CJtJQXfAM6h7DX7LfKvTBmDZ1JLCDnnzeFbbNXZrv
         QihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815746; x=1797420546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=dYAl/hFWKwjxOXEaJrSwwBrFfoD5GoP6L9p/+WGfHcXPOBfBDTJzwWbQ2q3brvi5nA
         dsWn3j2CnUpCjFP9xkrAFBceK/nsEjSBIgNAEPXIAofJJxaerDywhhNwsVOCN2KoIRkM
         lfmJ6tp5oP9Gbgn4hY/eU6C7Gy+4s1c5Po/J6rq3sfLG+jtbFZwtJNCTgzGkxjzBzPbe
         wfbdHVXX5t4FsNTUiBs0aW8bOJvBuzt6wU5pHETVfvcO+nUaOir9J2J01r8GQxbzjKh7
         mp2tjfhVJ2pTy4OVHnMBzVQdwjzHq66gdkkMx58wLsYwnYK9PTqO9kRva+0hnc0IFuKr
         M48A==
X-Forwarded-Encrypted: i=1; AL+hErGPUnhwdDnZvJ4Vtd2xasdF5C6jBegk9sXZpUaqWmv+dhFJ+qgKH4cNiYPseIPzbmnjNUgl/wJHQfb27kK9cWDJEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFybTASVO5EE9ax4RcMAaH3k7Emw5J5qkP6RqOJWqxfza65Av2p
	MEfrqIPZuhvVPoMFQT6TmrA7YjdHI1+GPtavMQDrI6GyTdh8PApZ9K/6iMTWvYnF9b0=
X-Gm-Gg: AZFdTZdMO5oy6Yxe9Oeakb5IVuLUKirNbRjXmXNAqP83G4PweA1moYRkGgFZRlqueBj
	bB0RmBgrRPRXSHCcOdocMVujG2SIijphXx46tW3+KS29jcvsbxat7YrDAQLmyq1tDI9jZ7OTK3/
	bw/AtQ3qq9TSX4il5654gVKmiLIwKlnnzK1Gz6f52R3uXkzInZl65uMqAoAJZHurmT1zUq0b6vF
	I0x+fqiWdzFswuKF86yCMfJbd7nRycxlL+8hkSamnh6moM3yor8egkzY3ZI8CLp3IiJL8tJO89C
	YeS4WrpaOX4Sjl80KJGlDK+Rp/ZnseRMys9P0ARCIoaVCQPeVA91dsURuj7gaQhTG9HRyaicwi/
	OomkhEs1mMeroQqa1+pClbhmjwzxdwXBDdmepHKGUoENgCZgVjtcbNuIaZlixOfN8dIPbT3Wykk
	coEE4zv1rvz5myWKQXOt/qno5uY42Vt0hQTwVP9xrKQnRLqTCkuI23zzHB+QQY+Hb1iyOeH0sfd
	QNgWlr+VO4HhxVUBk7bgXmWaDlN33CPYl/4HOqfAfXjec9kr3cgwDKFyvtlSvFME3OcAXz4Q4U7
	ny2n2a418ixx3LI2pfq9KZMIE9EyuNcy4kpeLvCc2Ff3oeq20Zq3bzRT72hYSHmCLwELh4JfI0F
	/w442dJsg2sLYWajMqLE=
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr189095666b.0.1796815745952;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:04 +0000
Subject: [PATCH v3 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-gs101-usb-phy-orientation-v3-2-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index ccaf0f27c4c8..f647688c3bfb 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1745,6 +1745,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set this while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.56.1.987.g2ec0ab4260-goog

