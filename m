Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075882;
	b=ZHRADrrMWKF8PTktxhJTIx1fhkj/g/QWQm/pF7l7fT1BvtVTb3KNLruePFAz1O+bu6+j
	 lmKVkuaDt3fZn6i5ZocpparcTyVFmngwrKSv8HQLg90uhQJuGJhgnV+gBjeWdD78HaptZ
	 e2F5UeGVEiYqALPOm2JOMXYn9em9Ue+SLZ/LxIyUyrpFiuh2/n8VoDPQy3hkK1U0iRTf5
	 tOjOPpwlTrhS5NLbD8YmH6phi1Rj6j1egfuZLuwQQuQMEMMS+7MWy9Uw6OngitiN8cdJp
	 QbgTCvoun81WN/NMps9GC98zTab2xWb4UQPr+5VJVeQEgygwJGnIqSou6v1cKvKcYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
	b=F8vLEuy2HO+H7mAEknBiTagRUi1HhzIfXrh0Ex1q+j8lq9PyneEel6JFWpTB0ScJKoiR
	 rRjZmsH60bkN04QKSbGffmU0eWlXpH11rcOJQauksoZM0cL8l0+psNQwL23fGTmwrEFkB
	 4MlOLLl1wZNobDjvI/wzfw8mzbLJ/uhK8wkZ70Qa75KHno3cFAMZCyWJtweBQGXx4Rjz0
	 gjMYkapeW+DoCeisa4QySpdgGTQ4hQnHuVT7vjNGK3T9FjEAcyIamy+ShEyy9e9Pn6ZjJ
	 VPyUFpfjIuRT/c7lmvapC8F6yDJiMFniEOBy+VF5/u6rf2U7VD5x7jb3UAha70Euh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BD2606A33B
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BD2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-720bbdbdbd2so797252eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=RT1ZGRsU24cIyfmavtsVBusTjark9nHbIeJLRNOOg21oOZXCgnz1hrVxlu/6alPtRi
         +Q36dwztYjJ26ZznwMHG/vAdlMUR5gz6XGAHL8tk+kAfsrnecHzy2CsLjGCSExZKHwv0
         ope5TRYUbqEf0td1wz8O3vA+EkDnmRBUU/IJQyfvlWalrZQc+hO9hU3UKqcibfo3927G
         MffN0Ihru6yVRQZbELCN0wOA3N7r9QRFgYEwZfjvwGosHKotcpO45nCefrIypJOMH7gW
         ZttHaeuaCn8Ng2Xim0hZy6tA3lC8A8iY08FYGG3PHkS6kzAzzfVPyrGHhlWNUOrw4xu6
         tZBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=BOKB/BGD9kGDsAOyH+zD4XgFnN0eytWN6vIu9cMOWOrVghorOprOpFxeYp44yPmKNQ
         QWoBrNGvtg1oZS0cJIFFSAn46zbOcZenirXw7q8N+XFhev/VxH1Ve7pisTm3kDGRk8JA
         wIN1UgSHfA53Dmh8Oyxxf9OnXXQc7WjbR1wap6u9zt2pxnKtUtlzGQCta+O2r+cVekpw
         tu1IL4qq7B0gs8M4T0j09SaGA3P4EIU/7lHuX9OPSBze5bqQ+sMFrBNrHf7q+fmU0RnO
         rmf/UpQuMdiox9NobITRVBTedY17OdllLs77ikliJ9ZHxCzY2+BMpQs4sdkcH+Vl620e
         PFzg==
X-Forwarded-Encrypted: i=1; AL+hErFE4+5NEnPovqjuVXh23AvFKHo/x/h+YkaHisnffbFtzwkLKOl0MNk1mvLaXxxqM/sAsvHKjRKNleu4Pdn/DrM8pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDWMR9klVwckf6LbOwjeH3lOxXwCiovHLXAG4nluwIei8893yE
	mvK3ladLx1BNVL+JQPI+/36pFWucIjiSOCfmikFIY84v9f/z6OwzBacT
X-Gm-Gg: AZFdTZd+RZqMvkz/U7Vbshqhd9F0ez2OgmEWNwLuDnvVvVIflfIZN5VSUQNnPpsJdfy
	d/vRNlrIKDZe8XqKwkwIx7f3X+dvoEFAi1lhh1cTzYyelgEsSqAziIyJnApdeT6a3TPHt2uSRjI
	uqfjznIalK+TQSZ0amS31jjqsWFrQV16v9g/+O01HuXSxkFziTCrrLzyRjax7WI/sh7xYdKH2e1
	vk4cEcztwpynzwxWFQvSzv5pJFbEJNLcuCU/+5O0IclhpK9Q+YIOZgR7B7C8uTH8sXkqSSZldDt
	s+Os68SDw0rxLxRfOEVGU3wsp3SpgA+jAF7Xb9/hf4nI7EkLe9KBL9EDUJguaqGc3sHVQY7NzZm
	d6dl1e1M1ubK4cVcWpt8rnqsmP9Jhei/HVtjBAEZiemaV2O17HJGZWtM2Jl0i2e0gvLoJFypYCC
	aCEpP7jXKjuVMbKs02cztZD61Rxggf+ELAC544FKXAPLtLtgHxgSUBTvYL576iTj0CQtfP8hcho
	m9GkEXSYaoOUGugCe1pQi4E/vVY/CbPIGIAdlIq9NPmJi4X5eKOE6RJqqr0HC2bTDs77DyDhmOO
	myHN96SD2C1U0GEucFyXe3ChrCEAbtWxkcXiLRY/BPqHfa7KVEuj+bUn8Lg1UnVa5s2MGwqQ78Y
	EV1cd/OQ5yOwkxZ5694qqkXEFvHFTsC3YgFfMpGNJpWaKJ7HjNA+/xymJ6Qgr9StHDNAFGMnzjW
	72CYVuaGL/xK6NvOxge6b76T7RrY0TvDVxyg==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1

