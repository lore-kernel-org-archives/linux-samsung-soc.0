Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075886;
	b=Zhbm9vLYUZBRcbN5fPHeiwCOX2GwxfE9rOaDbbKuGuFthixWd1nXvS1g9tiB2EeoAVks
	 w0KnVITs215XXVG3eeZeENBiYSanQXi8ZAnAtewvCDiluvgI5QlQvJsV3sbBsG6NN3jIF
	 VcWt7ibmiPHuGNyMVGOPWDFMsOWfXYT1UKKhjdMsjCZaEpoHBNc/JMXeeagUAbuNoc5bx
	 h+CN0dTR7O2WiXEYBFJHOJ6hqlEGaXRhK3xut8a6Wbrxx+GqTzpY7n+u0lv+yui8p2UUA
	 xe3P5GRKlGhMhVDz5RvhXZ93+gmocQGtA4SuYtYAyX6/aXgMRXZ8I+kNkOgDsbZl8pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
	b=FHgDyJqXtBFFPHQL6CnpQz1/hyJW2ZS+Vz1AOrJQ5hiSr2ZCNGPy1LIXbx2LomY6dA/d
	 XqM8KyxjR5c41T7Q0VQZMrKI827Mzf7Qtg9RWaMirHOTWunnBwQMTJiLruFEtwOQHQsEZ
	 lGRJL91rxXK/1teKCiESC6KnFISFlW1jiUK7FsnHMUtvkFzgyLEvwJnAA4/OcrDTX+IPA
	 GQZmYorf8HfxQgXbKiQYclkqVORssd1oMYhueyva7Hd4eHxkYgEXZJumbtUeCTVLTChso
	 K9hXRLL7Yz+TZXSs1ihATU5jl0jj92alkzrBDx05pvqS5kNVB1C8hdhDpJHUx1RQ2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87057606A68B
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87057606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBqdCc0U
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866a9a463b2so286308a34.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=dBqdCc0Uc53K8qNZCTWabi9UDCm3EHC4Ih9TGpb+U5YtqwpxYYjEkt215VGQWeWB9m
         dKtadaIgKUCSIL8thr0DP2F2iYUqndNHTfN5aNZ4RxkIW8K438m+csW2GnIrBCqjtWRp
         m50Ofi7GOpEAiAwC9P2Fsikm5DJH90dN93F8Ue4PUWmfoIQTUSQ8IyDMnMBe4nyf6f1S
         FMOvItRARfYamgBnAW0We/6r0MO5Q4glp8zwDHTb2Yjy3rjB9vqLSoqiH9zvJeW74gDW
         9YNsNt+fM7O3NgoSDG1sVVlJA0AUW4i2aVCNmVmY/ku9yK71JYrSsOs77MKOSvouIRy+
         KLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=n4d7vmjyn9qjwqzk2ARxg7rXR7F+43eYuQP8HuuJRvV593PoHCyhgCGMhNM331c+b8
         TinPG3o2hZ95HDj+QVQSsBgyoYsOgrHwn0m3ONh1djZ3qOwWyZ8KlhAywMzxX3I0qHuR
         lvxzYkeH1nuB5vUVLlS88VkWOXr4H3IaIfj1qfsK3rkkQPOH0kIAjAav8u71gfPmP+vc
         5Yqw0RTPDEV5TGGemgx8RdqsTBVMknRezqaclhXcw9fAuoq0/v3REAMRtX3zsJ3+PuRx
         AVhNypp9p8dNYynhB+nGXx7tC2f4VIEIEr4XohA0x+oXDC2d+xula9FR0ub8jAWhfP6h
         a+DQ==
X-Forwarded-Encrypted: i=1; AL+hErFCUUx/jCM++ji+gz1H8Y32VQRF42xlqfJAEksr1t7WifBG7Xaq5ubU5m9c7G7Xk/DJSQpb4C4wZ+LIqemGj1ufJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ1AmRP4t5CqNt42Z6V+JfZNQ7IZBb4xg4YuLfCFWyurzsJxSk
	r7VLBGoFUEjtgX3KkTIzBbViJqlbrUDliOVPRjUGz1LbGM8mVSGy2dgf+n6rhQ==
X-Gm-Gg: AZFdTZe+vezC/67A98jUeVkkoeg5bWteJ8S0XVqZTaCe8ejVtjJ1xTutgErW+4so+GN
	Rvk5k/M33V7kcBfa52TFZ90XcYLKv+yAGIRFGvdEWkuYJpTA6/vdzz5fWvZkNmPNNb3zoAdT81l
	LAMJSAX3y/aFI5ivK6UmVmyf1WJlbYgw4mfTkOyZQxr1hFuGzqjz1yW2HsjLgZrhyUJqwWpFTFn
	QRy8sMmt4gOAOUyj9xApaiia9bSXMLDUQnxc/+4hbam7YF+MjBOtIBJQbMANqwUJ83EgBXvdVcq
	Spj15Jthce3/Lm2GwYgTqZozR7EesvBygOfXkT7BX454UhmAF7AEncZrsK/q1NiIc5aFSSCzvx5
	OMjixBzssaz5AgXhQH9xI+36cij6wVwxFovhX+PFlacXxUw04Ts5Htyrh0Mb3az2W0Xgm115V0m
	rCA2y3MPhY5xvcoJ6q2MzdN780LueJ+PvjDo+RjLrXqxGTfn5ob1FON83Z4aVg2MjFEJRrf344B
	hG4LSYmpwNz3lwGBKTvkY44kP6qKR8EMmbc2xnqKm8DZboIPPSXl7MhlgxZ8xd/KIB3/k5anN+J
	Es2N1Ue0B9KOy+qkq1H29PCkie4wPpou+VjNypOUs6DAfo+SPieGU+Di0uFKIacUYuxKHEfO6oY
	GbAhurwuLTykPwOUrI5l0+5I4Plglu75skAB0cWrHUGbKgngLC+z2BkojD6Ig4VbF7VXFPCQxmi
	tejenBxe66ngFhtojp2pHvk0YplBPqPKDTIg==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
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
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1

