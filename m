Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252871;
	b=hfMwWhRu/SbkADq/jh1aQZYjNNCSSNSCLErAyDH1OwAuuih5b6PmTXqmTtYNLNRp5rEG
	 5KoHSY3AYg6Hc/4UBAY7ru1+o7zrrwG84QrwKJsA2Ax7dP9d+VYCXT22QmWhkhLDETQBc
	 DF8J8uJu93oSeUo7g83/LLlxUjtUPYX6bYaS2tg6Z0m7okwOI3Q46RbgAttc6JQPNFnYN
	 nAVt6ZruaNXf2y6M+Y5ojCCPJektxEYUXP1WNFKCgqC6BFqdDONjxuMOegsO0NkOI5ytF
	 vPyOQ0rSFLsuZjLTo8BdsKFYZiT+ryaNyZ0Shup10yTD+E9xDh58Ah96hs6QG4kmp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
	b=XdriRYw98xhJ4RL8nM4vknbPoE/b59jLGDLT7M63MLCjYEgrgPLTuCidA9kRRTcSruts
	 nwmUcPeP6fyA6Qc3DAkSIJdEBpMdVc0F3k16tfPoOhtZ5hyVBR16swswOkJ8Gfe9j5MzE
	 wE4LjEt0WS1XGhrPB6DcULMH92+u6vvR4O3PgVqx1eLL/rXorzote4iQlOoXPfnzEGlIF
	 KEfn7G1pYvUPZqyPORynyRmTOjGNO5iGOB+PLC8PJ5sHjFLO4shZ5Up8vanZafewngp0N
	 vqyeJjPRAXTICCZ+gBolrlXosvFvJZQnNdFY4AHmKGBnG7E2xB9heyHjdE9uiVx8bxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9417A606A690
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 12:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9417A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1750053b3a.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 04:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252870; x=1797857670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=uT0KOek6befcwJYM5OqGLhlNXtHLCxQYefBcRJek3/k/VOCXnZEocTSO+eDZPWOPl+
         nceUiRHIDmNU1ksw9EQ1bVcHHfWmqt3d0jR5eYeH3b/a9bCkhI5LvwtzxutB5cShvVke
         KCdz+bcxc/m4tMns7Xih2aA11lTFpEhUslhT1RdHkjyv3vH8xanMwRE9njYECXKRdYLF
         ZNkMqlP6pERD/SB8RKqDm4tSs77qdK2FCraVaFZN6X9wh3GaPxGiPqVVomqScJLci+iG
         PQ/87335jw4cdT1NydaEi5sbjaWkle0Bu4IzgwiXD2Al4IrVniYQkbdPa4+6C3/8JlkQ
         8CSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252870; x=1797857670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=VV3Wge3m27lInG4yfqd57qr05DS5S9nSTvcgfnuLO24nyHSpYk+LOEZ277aoOPHb/8
         aIqQfEFgLgYoS6k5QszMGCacZyt7tLZLkdHy2tEVF0lW0IF/ikS1q+x6pCqNVhP0I4Ae
         u3sLMPGNQskIUq8Nd2IxCrbp6ah5VQSk+sGrDmAVTv6aBDAWr51/PuCmsjBucyCp8NbO
         oDgUpP1VaS+VSeteOX+Lt7D6NYV1HqUDHDXjtiSdk3Gd3JO8ckLyZ6L7rTG81HQgjkr+
         UEYUQGPP2AYLc5jwKWFhRKwnc8cPfg45CymbaJY4QHraAssI0RLZYeSnRfJ62aSbP2jn
         Q0OQ==
X-Forwarded-Encrypted: i=1; AL+hErHpP5qgt9HqzFGR7MzNuZJSt7RgRTW3HqFb9eRSBwpERQFBdJW1FDb1B4uPfiFrF6/PEcEI6X3AvovYyJEbo/L35g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0yozQpbtfoaCdk4cu1p9oYklIY8ctMVlsWeGMfY5amqbvT2wL
	0kCjRjLnxnQ+NJZ30wq8Sab3K/xSa6PKuCo4JzGW3amXJ80ogNsY8AB2
X-Gm-Gg: AZFdTZcOP0e+EiNOqFyLgaE6WnceCwGTT4Izg0zUb9Hb876g71+jce3ozVx5r79i/cv
	gXhS+avUzuHi/ytv5eS1hus3GtjXgw3RoE3ZTH0PvWQdZZpi7sML+dSld7SBKAIXdGHiioaWjcx
	c7XTZn/SWcIF7jqXrDe5Oqw1twQ6yACh72M7X0L6Lj67VkEs0RwzafD0qVM0Gmgue/qTlTTqjFk
	mNuzhCWPGpsNknMEL53bPiwvvSmKN6eI0zv2uy+edbpM59QvewypKIj4+EQiKmCK44fZ0Lshg94
	2QROE9LwH9QMM9Tw7WWj585xfQJee75CNReFCtpC55TD9Re3CNESf4uEGQpMReyhG2psngeTq6N
	6XVrcrlOESBgcVEDWjg1uzQ1o6191hxQ0iqTl0949j7Qo97CcW//uMy0PN24rgpxB6aCcPHHM5z
	xOUtD8/qOsL28CSFFogTBJaMS6/sNxtGVVUYF3Zs6JtGCTSPFc8E3uQIkZLibHLJk8C93IMRZ9V
	6n/QXmdtBv1aU5uUuW+lVZLAiayxmQYV7oPQQ8quJNb0Nd+tpCzUisY832jGPfXBarqtbZZxehR
	V9/CpR3chfkXFT/MnNUJmb4a5li2jr1EVV7qgRe+8upxH/jk
X-Received: by 2002:a05:6a00:2e25:b0:8e2:3d05:bc21 with SMTP id d2e1a72fcca58-8e984bdcfb1mr4962198b3a.10.1797252869921;
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:12 +0900
Subject: [PATCH 3/3] phy: samsung-ufs: Simplify calibration state
 transitions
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
Message-Id: <20261214-samsung-ufs-phy-v1-3-2a61ef0a9cf8@gmail.com>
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

The PHY validates the calibration state on entry and the enum lists
the stages in the order in which they run. Advance to the next enum
value and wrap to CFG_PRE_INIT after the last stage.

Keep the early return on initial calibration failure. A stage without
configuration still advances, as does the final stage on a CDR lock
failure. In the latter case, return the error after wrapping the state.

Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 33 +++++----------------------------
 1 file changed, 5 insertions(+), 28 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index d67a114f36b9..e50d685bdf68 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -89,7 +89,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 
 	cfg = cfgs[ufs_phy->ufs_phy_state];
 	if (!cfg)
-		goto out;
+		goto next_state;
 
 	for_each_phy_cfg(cfg) {
 		for_each_phy_lane(ufs_phy, i) {
@@ -109,37 +109,14 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cdr) {
 			err = ufs_phy->drvdata->wait_for_cdr(phy, i);
 			if (err)
-				goto out;
+				goto next_state;
 		}
 	}
 
-	/**
-	 * In Samsung ufshci, PHY need to be calibrated at different
-	 * stages / state mainly before Linkstartup, after Linkstartup,
-	 * before power mode change and after power mode change.
-	 * Below state machine to make sure to calibrate PHY in each
-	 * state. Here after configuring PHY in a given state, will
-	 * change the state to next state so that next state phy
-	 * calibration value can be programed
-	 */
-out:
-	switch (ufs_phy->ufs_phy_state) {
-	case CFG_PRE_INIT:
-		ufs_phy->ufs_phy_state = CFG_POST_INIT;
-		break;
-	case CFG_POST_INIT:
-		ufs_phy->ufs_phy_state = CFG_PRE_PWR_HS;
-		break;
-	case CFG_PRE_PWR_HS:
-		ufs_phy->ufs_phy_state = CFG_POST_PWR_HS;
-		break;
-	case CFG_POST_PWR_HS:
-		/* Change back to INIT state */
+next_state:
+	ufs_phy->ufs_phy_state++;
+	if (ufs_phy->ufs_phy_state == CFG_TAG_MAX)
 		ufs_phy->ufs_phy_state = CFG_PRE_INIT;
-		break;
-	default:
-		dev_err(ufs_phy->dev, "wrong state for phy calibration\n");
-	}
 
 	return err;
 }

-- 
2.43.0

