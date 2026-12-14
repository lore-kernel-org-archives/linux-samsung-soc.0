Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252867;
	b=BkiylzDX3oDtI/LZo88lzCjsyMTtY8BIVipC34HIMPSUXJtPibYkOjsSi3CNqoIZ9quo
	 JZzkIKZBhP1jW88/JE9I72UGwoWB/+0GmNod7I+bsPpELBKoN5nYjVWlmWZPdY+kXmt0T
	 Zh9q372dQtpZerjx1MtQXNXqYdp3Rc2O1P5iTZLR6O5P33uE/CxTc0fx8HHs4YnaoEIpN
	 UIKQs/1DS3QmfKanGv5rwNAe1kFv0RYPdGLuhG0w3XOgdtYpAo83HvTyph3tUgb29QKFy
	 rWcQnce70PjFOqUqVCKe1fnwtHYXJPnSkl+u+uMersX67it5OJqOj7bkcOevHBCsWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
	b=Dtsk2J7SvjDxbLCaV0/3v5DCpg8APdK/RkSZ4r2n2Jd/bMEbn6Iyoh5T2dpy7q4LdMuk
	 gp9xNoujF97qZpcyMyCte/xmctwREbothOF5qukakDu1P/Qa6z1lWxQqV37fLdqjAoZ6H
	 kPdpBEQARMgxnJC8pkB+Uazedc8vzMYedrXYrnzFeyjzcYQkBA1dIfJJFENGU49kiFoS9
	 JT4l5EM3okuhbIQYRjrk+1iTW8EoEFy1LREeQeEd5h0ra6yKBNFBIhYyPzmlhPRS1EkZb
	 gV8DKZiF8dDuddmz7dPVia+7pZwfW8k1rFlgYc+h4e5r1swumODXPCWb6zYKAr/bfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4B2606A687
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 12:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4B2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1237978b3a.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 04:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252867; x=1797857667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=NNww0k6CaNv0BhLO3FnlG3g5hbbIRzzT/mK4pQy5iySuXBc3YcDSoCqHCVIb7sXbWa
         wm2A4IjdfARCAJ+K3Cu5HaKQqvxvxWaSh2UqdIbWEoh/SYiKr/1jIRpQopzPDCx5FV/p
         TrgIZK8zdoUAC5QIMqPpWysuISUJ2wzT2En8OcLE3sNydmApeU18NNntmhYbJndipMT2
         BLtjNhCtm8/O2evsVRP2fzx+VlzDWrgXX42ts28c3UtJLd2L1GUSmiLjRj8WE968zbng
         hNhHXntD1ixTwH51AJhWYHdLN2yKs2LyQjVQNXtjqYN1r37drk2Js77YuKGu3C2sKVMm
         FtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252867; x=1797857667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=f1J6vDXwVpEzDT5rF9gR7C2zcndN1uoNRXuQxBqVFUU7peKEPZYclhQBxXZPiHgRSA
         qZf1ZR3G3j/ysHCt96e78ZPhuHvgD0pOF3OqMizsKcMCQEPGy/+2ZEpDwt+qVIpHK2EH
         VtidnqtRK4dJR3BQ0xKZLbmXido+qxSU8PC99PBl+XrXRPw2Yo4KVRulFQadPCM9G82O
         MDVBHxMoTZHkSg87+w/s7+oW+Kyi42Xa6hICLz6iWKh3oqOpUOwdbbxiNizhGPTTBK3f
         UGU6cfF9rmAcATKign6auWIHl9mbBk99MQ39nJqDh/UN0JxOxBaEO7x1pB63udsCILmF
         WkxQ==
X-Forwarded-Encrypted: i=1; AL+hErGXvhCe7w2l8yt23TbSfeJBx1voCcNDjJlZ9VzLZ7xZClGeb337GYpilupHydfihJBFU4k8U0TFb6o4VHWWvnkV5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOcBdkH0wvzPlLzopDEgDuiGfwMLFkzbeRosxWJUPsl0WwvFCh
	BoebtJuW0pgMAUrlNCtFdJXsPjW/4YdiyqI9L4uSgl0mZqW25t2ggP9nh+ogoNYQ
X-Gm-Gg: AZFdTZcevpU2j704BMoZmfMI3fQGP7xB/39ekMnfp8Tx0zJCEwz5eDg+v6qzS3lLH2N
	h9njy2xN9OZtaVP+DwBFYSi6De/VfQUHlLS4ShY+zYNVL2dcS6Njr5I+wciBOqllKa6GBf1uJCU
	hHx/Off10WlT5bk/6LzR6A0yMOhFaOWkM70j4P/JXdH8RbnhhUvzdvA7A/HVyfftE8rXNGgtOns
	10rZIO/AMqP0X5QyP0R7fiVn68SbMwlhDAeurxAy+IPQAkJaslF761rqUQw9aqMX5yyPDD5b40a
	4kGrK88Bv8cb6QZmAPlZgrUggcwOOvTjlOVnK4F3reRdpSOedTzoo7yDs3N7Gn2ZHIbbEaY177Y
	lQc6FkJwhrn4yQOqIHph/w6eRA3PTs+E+xrmq9FEJyIr3iO+iCZqLiToFTP2O8QzAhT+N1zbS30
	rKbzQ+bo1KYysOYJ4KK5GjgXroV8fPLUmNmUG54z4nlpSpn/PVxOsSNqlbR7FaaGnJUlCOl0Tnh
	wIihH1fYGDJBg5XgdqL1FcWdK3FknMz+c0F4tcRFtPmfPVzOOr/jzM5jb1YU3ZYeAldKCoPrsZF
	z6KtQxhA4c6qshfc87aaogqSlBg=
X-Received: by 2002:a05:6a00:440a:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8e984bd9cc7mr4728789b3a.47.1797252866558;
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:11 +0900
Subject: [PATCH 2/3] phy: samsung-ufs: Keep the initial calibration state
 on failure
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-samsung-ufs-phy-v1-2-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

If a lane times out during initial calibration, the PHY advances to
CFG_POST_INIT even though power-on fails. A subsequent power-on
without an intervening phy_init() skips calibration because it only
runs in CFG_PRE_INIT.

Return the error from wait_for_cal() before advancing the state so
the next power-on retries initial calibration on all lanes.

Keep the existing state transition on CDR lock failure. The host
does not retry post-HS calibration, so the next power-on must still
start in CFG_PRE_INIT.

Fixes: a4de58a9096b ("phy: samsung-ufs: ufs: Add SoC callbacks for calibration and clk data recovery")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 98cc0b8a65ec..d67a114f36b9 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -102,7 +102,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cal) {
 			err = ufs_phy->drvdata->wait_for_cal(phy, i);
 			if (err)
-				goto out;
+				return err;
 		}
 
 		if (ufs_phy->ufs_phy_state == CFG_POST_PWR_HS &&

-- 
2.43.0

