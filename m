Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970131;
	b=MUeIsKjb/up/VuDIeNC5gHWjoCTtatk7wRdVvfg4wHm/H3TBoMmy523MqN5iFlPY677W
	 exaHqtb2sBOV89ViisMYlkjg95ptgMyngmEGQ074wuzD9vcx5inF2PXM+cDS1bnbFqnMy
	 KxQaGFzD10n38lepikB7wVPfzD4QsFqAXIoU5Fotc9bfqmWZ9szOMEBdIv8pkdC+jbRoP
	 GRLh/RMn7yUIvMu+qsNwdB3WqSWteujHyVxOjKSWFnDT40shdRulf95zyfXYvHWA8N0t6
	 HPmhTHJ9n2YFlni/fd4XgId3RVny6kQYxG8XZJkGfiJOiYFPV73dLGcxlLGaHT+YZ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
	b=3lk9Eez09EqKxjwFJZeoiAbg3U0PSRuEpWJC+HJ+Zku8TxjReqkHrThzHO4BOJq3CrJI
	 RdQ0T9kHy09QDmy41JCQuCx2VWWw2+agIieOt/TP7B70sQf1CGgtAARcQHnwh0FJTXxds
	 BJRmgx9D75Xz1UJr2ShscBshUKS0oFKTTKK5GOetVSfAS3ppitP5pRFvwewj/iHp+zsju
	 y0VT3doACB4QbXQdMxIW9ajB3mHef3EGain9Fs7E4Dva5trOGiaEEiR3yFBoDqycTkdqu
	 wcdtZJ29LMJJSkfkfHRB32XMtGXSxgIsle8Kt03g5I0r4hBQ2/TpJXVM5sE8JUIg03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pY8YY9Sz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6EA606A338
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6EA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pY8YY9Sz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567aacc198so199546066b.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970129; x=1798574929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=pY8YY9Szq+d9M1rvqnF4EqAWo9BaHDKe+Rjy+9Ffbk2lE0wj1Oge0EXR338BF0m0kP
         1M5NYRPEV2xjNpoROF8PLTbNu17cP2PKGyo/aWDRupvasHgY/8F8S7wPEj0xlBUYJoow
         NNDDjkUTwFqHYQK5zuvZ55H230Y4yrrSohylkmvZyHCNgPE20/B/tpLCNmBR8MJGe7m7
         FK4xmdOoanND+MbnRpm3yCqTsqBHQsGYbbMpt03Z/CvtqwSkqU/JzCOPSaQMucd2L9pX
         BBG3UJ17teHVq/oxrPJQaCBrDU164sjLVjgAixIVBOn5NgHvFbg/YgnIq2vNBPhJvcQG
         N8LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970129; x=1798574929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=c3tc6XehqL6naHohlvnTh3WRLDRrh++QRhwaNn3FJ7o7/2pn+s0McesNvaroqpMpyn
         VoVKAFIGmgPRi/xnasmmH4J/gTlP6GcuazhzFVudpysKlf8fMEAEfwzeSfIORjSoadzg
         8/X/nyNW6sPIMfkUcBVRW4NVNLFZlEfoQAaXrPZhmt4BS/PHz/AvvD9eBkXboYVpXV4f
         fBYF0bg3JBsbblqqQzZkaK6BxGTB/dgMv71AhvplANIIrUvH8V1nawfRAKY19n7LQ80Y
         woTEyk3iR77iPNt/IAa0LzfgdcAMgiPj4xKu3KakJc9/NMQj0hbhnpWXC28MKwaNyAkh
         9unQ==
X-Forwarded-Encrypted: i=1; AL+hErGVO02C7KHuWeIWm8Nq72SUGVw/jEwCGJEZK/3PZ/ZNNwdhmyEts6J/DB8QmFK8+pokWh50dFsaGtSOL+9cyMN14Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uENd5Zz+947295vo+IifGQr7Pphb2IjbI6tuBKKzWte2c7cZ54s
	uzutACiM3xkEf35xFIJaZFCKtH2wxVxusfNzz/QAMQZyqkiVbyYUCxMKwZ3uy3Nxo5c=
X-Gm-Gg: AZFdTZe6cvOlrwiwYdzlKbc6HSv8090iMtMcuSX08vbSDx7IL/dKZiHwWWWl9ulwlI7
	lOOxBN4zhPgSWw07zdAZgIBSkUWtZCb5E3xjRYUehfMs0en00cmqbAWACTdYQdT8FjxwmIrHFa+
	5Ff+j7T43coOvKk0a7RJW1LOo0C9LB1DbvrXHMJp7/otgREGPt9qe+u43umHsg1e5mW4a6+PA+t
	72OqN2F8lvv7X6qvUEtsfJiMCmeXDF+ZHbkJVJKjKHZZ0jst8X2xhrNsZnrJwPg4evDWXoAsg8P
	SInbZ1xmUqS3X1kqRfU8cETeNLBDBn1V0Zs+V3xOhHH6J0dhm/Z/o2rlY4ZKDoPaUl04inHwFtx
	1Vb9HvaUhGM1CeJyjSMnM6dxtnCx6zfkm9496RcWX7LpFDSvsD68qffgt91S0nDIATpY/FpF1qA
	qQId29/mxeE67hWs0s/HK7ZUSwY+7aU1+FaTOyXkFr2g/6/EI99UK+iGr42wYwAsrBbtQN4a/EC
	n9XM5r5+zuRflAo2OlSz+nVfZW+wZCfEovyfsOw6iPJj/CMmcRIIh4rQ2QJ4/AdgRQpjwTiZRA8
	UxVTAJJYjOoUW2uxN46Mqe7TK0JeIwz4xF41NoaQlqANMLK4ngAb11woy4IowuIVyVpVuoiRIHp
	6OmdcROQZIx81H6eANbjPdBc00iTwibZDB0OzmH+aX581A2fEIQ8y2f4CkYqX
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr241465566b.14.1797970129295;
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:43 +0000
Subject: [PATCH 1/4] phy: phy-google-usb: fix UAF on module unload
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
Message-Id: <20261222-lga-usbphy-rpm-v1-1-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Unloading phy-google-usb can succeed while consumers still hold struct
phy handles, leading to a use-after-free.

This is because neither google_usb2_phy_ops nor google_usb3_phy_ops sets
.owner, while phy_get() and of_phy_get() rely on
try_module_get(phy->ops->owner) to pin the driver, which doesn't happen
in this case.

Set .owner to THIS_MODULE in both phy_ops tables.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..b820b1e34ad9 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
 static const struct phy_ops google_usb2_phy_ops = {
 	.init		= google_usb2_phy_init,
 	.exit		= google_usb2_phy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int google_usb3_phy_init(struct phy *_phy)
@@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.init		= google_usb3_phy_init,
 	.exit		= google_usb3_phy_exit,
 	.power_on	= google_usb3_phy_power_on,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *google_usb_phy_xlate(struct device *dev,

-- 
2.98.0.rc2.307.g244b56dba8-goog

