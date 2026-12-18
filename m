Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612099;
	b=RDYduxNNbptc4ynC6Ji84vcoVg1VSwOidOaIsF27r2XpK+eo/Kg7l5OSKt//mBa1MB9A
	 LOj0wJZSmdIe7xy93IJ6dzQEIQNWi4khIIWofGMMsUqdc/WNoq0h6Eog5/P5uNUxXlkSe
	 HFo5LHycK+KzrSvX32RZTyicLNqFQlMPCkiZ4G8+CCCB8kpLIZZoUWZn2afz45L6FVMVc
	 AOtrlkWoYBWzv8N7SX+ex48D+hM5Akrk7+eXIBqkOhHpzyUlQNKesmlMsuNDSWFsCtNq3
	 YQTMAK5aLrrb/wgP3nU4WgWnbiIe7Hjs0Yt7zHd9yqWa5MdFaS1Wtl+yk5iYgsDXeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
	b=eUiuL9nT7JqaoJ36EUlp0x6459C7NCT0w2Rzp5RJkJ9bJhfsW8AfqTndShbAc10ASfTu
	 xdHaoGAxg6n+UxgcTkUYTrUs0Opzyjazz4WrvRxJuxXJnDrzsvC3pQ5Wx9coP0Apze6nK
	 uwhxr4Bjs55+cXheFPkt80dofUNooJLT2+ZpRtBHOjKbu63WGkPJT7C6qLG/+D2sUp5B9
	 sIcgz3HeBUb+zRRHprcyD7YiRqdxvUtFupjLU8LGzMfXr67zx8QMTD4QcH2mc0lF51QpG
	 4r0n8hfIsQCqc7FLjU4ylewsMBGtx787OXQIyQD5fduk7cMigxL9u2t61cGZpsuG57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2A0606A685
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2A0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so8887715ad.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612098; x=1798216898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=r4atkbMz6S+JXQkxxIc7uSlEo2qRYP1MAd4EDtQXjD7+O0A0dPtx4p41Ga2MmgpJio
         tGgAnOc2Qq0KtRiqvxHWB54DXAq8RCbwc/og+8nolsmeW5HvYEpKZjRAqOH83qXnk7qf
         UZuzs4vKFL/U6nlwthePNscEI+55xPGPFRMF1W2pmpvsTIdtBfO5LQvMjy8eEnVqKc6G
         xCukmCU1+5YyaSTSeX0ulmUnJz33Fh2vrjUcZh0PbgonIYK5zHe3QkyqvaS+ys9aTyhg
         vBoV1QKGr7N3R/tIM92TySn91Wpkhop+UVFkziflIXqEn3hse/qh/0bq0qRp+vEE4Z16
         jdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612098; x=1798216898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=2oWr/1TOffL+rlpxp1iuuS5MHxoEIf4hkZLuBqcmjeRKTtbjZinY82J5ekXQpi52xj
         OYis6zIfw5oRCVi5gIUmvk9IbDJBfTy5HjmjFTnd8RyoUfgpEBt0ND1DTUgTK+3sNfQZ
         p/CtKUS9y5y2fk/QhvV+Pygx+HUVviSdkyikqQ8ilIVHAte2hYdj7AkIqs4QXDzoUUeO
         O2BB+lQmOQvevFgxLFtRhTAj2tcuFIQUfSkGNRJed/cnt49DUzhcxKNaw861tEaB9wJE
         PudUMO9zVsCnyXZwvfULDVSvmCfmNZG1mrZMF2pmjXqaMgY3ePxrh3cyCVfrIdcYje0A
         vekA==
X-Forwarded-Encrypted: i=1; AL+hErF5z5q76vUBphra3Z28wCkaLqwpmtuKSQFKuPkY1JcIcYqTDURxAGazLu3myQt5tqZrcfQ3PhTCVBcR0FAxOlfV9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZuYhU7rFqopaUcYYF1UWkdrI0GtPK+VeSVq66yEBkDq/k6EiD
	ISanCsVPSMphWQxnSpqOCzYYhdeytlnA+r54aE632zIW6FVsYxyd+MMA
X-Gm-Gg: AZFdTZe6B1XtOwL3m1/BaLeIt7ld5TA2JYhZ+RkjrqC4OrOzMCpPPJ9O0o0LuA80Q70
	xTCPwbXBF54NDWBM20VlIbtdg4uM7WyEuPRLeVQsia1E123wRFkSyVxyzKwnO15RyVb+OlcS0to
	J6oOxM6m7Js+SEqHFxvLURyERWmw0MGMpgfSxwRKnAytW0aEzt2vamoE09fRvO2RfyqMcLu+bzC
	om76b/ySlkgBwXs01EQ4FoziUhDgUwGgA+zzSnMaSQF5x3evcdKy6zx0S95Rb6aM0brpxFfQvNd
	c77fY2nE7nYNRIlA5ZL4Cz6LuNqdMMre1HwLOpyUh70ASThliGqxBdzZDwnot5r3wsel/grMjVt
	9m8ZKvcL6+wYMj5e8LxtUv5aIKMHZgOX4D7zxeQ+VW23rAV7VB0bQVayvnTzJ0hLyC8yn35V0Cg
	CgVM/ThBnwqmGS4O1RzJVYOB8N+UDiAjnHdRMvKdHrba+CEv+4jLre/I5oGJaFXd7g536P4gz0C
	ccM6B1WpO5RC0nP8/6yj4ssA7MM9/UZtrgq5JEtGIbRXF8gkZy+/BN4ZGWUCCHoicOPSguZNJeX
	pz38sloTa2EMpNn0ISasjiIhZceHLRxQCNKgf/rHkDHeJeG2A8JOf0rF4hsgUbUY8lzH50+iW1j
	Rj+PJ
X-Received: by 2002:a17:902:ccc2:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f56b6c08aamr25094485ad.64.1797612097561;
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm73442825ad.40.2026.12.18.08.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: s.nawrocki@samsung.com,
	a.swigon@samsung.com,
	djakov@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	johan+linaro@kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: exynos: register QoS request before adding node
Date: Sat, 19 Dec 2026 00:41:28 +0800
Message-Id: <20261218164128.4065204-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

icc_node_add() can invoke the provider's set callback to synchronize the
initial bandwidth. The Exynos callback updates priv->qos_req, but the
request is currently registered only after the node is added. This makes
the update fail and triggers a warning about an inactive PM QoS request
when the provider is probed.

Register the request before adding the node. If registration fails,
destroy the newly created node directly, since it has not yet been added
to the provider. Keep the existing cleanup for failures after node
registration.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/interconnect/samsung/exynos.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 00c81b7..107f5a9 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 		priv->bus_clk_ratio = EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
 
 	icc_node->data = priv;
-	icc_node_add(icc_node, provider);
 
 	/*
 	 * Register a PM QoS request for the parent (devfreq) device.
@@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 	ret = dev_pm_qos_add_request(bus_dev, &priv->qos_req,
 				     DEV_PM_QOS_MIN_FREQUENCY, 0);
 	if (ret < 0)
-		goto err_node_del;
+		goto err_node_destroy;
+
+	icc_node_add(icc_node, provider);
 
 	icc_parent_node = exynos_icc_get_parent(bus_dev->of_node);
 	if (IS_ERR(icc_parent_node)) {
@@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 
 err_pmqos_del:
 	dev_pm_qos_remove_request(&priv->qos_req);
-err_node_del:
 	icc_nodes_remove(provider);
+	return ret;
 
+err_node_destroy:
+	icc_node_destroy(pdev->id);
 	return ret;
 }
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
