Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075888;
	b=SJ0uRFqTSFuXOQsw3xHcZgt5puySn/Tezva+zBQ1Sh96XcS1AEOMHKu1ucLk9tBNqkZB
	 Zut13oQyX5GXpjkKwkqsxq1jrQ4gy+f6fz6DOhsC9qut4Q/Ailg5uLT6pGMmMGZ8lv3MF
	 UIfgdZlSvH+74CONSw1/+Jj1incQGVXYEIptKrp6l1/jUWMFnNTgjluCfT8U6InaC0N59
	 SOhGE74kr97RcBdWLsBwFGmjIdW81GUBgDA+DuicyOQyPBIQN1Sxnnu8sryB5Niz9o2X0
	 bwgY5lItAmCKPXVD6VSPURgYRXTRjsyjUPuA4MNMtn5FxZYWII8rILAZjh6LJ926QFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
	b=dm/Hr1rRTFMJrkXWgHm4PM49r5ZO5QBdxTMI1mvHMpfsz9xc0CxGcX+nGh4cYlGP0dG/
	 GUkoqYQInQv2u6ZYIDSAqsu2W3rEIlszOaNTisHk5J0PszNV8EJGpaLXhvGYKXKEyZaeM
	 v3ZobvpNh2ucqr041spKPvVm+U/ZNWqiXdEXLNFrawMUPnembTBxaL03xobLbQADT+ytX
	 rDDtDYKA9fUpx6HPBpXPTMYuE8fxZJ6g7RJRiUoGVJNESNrsmPEFJt+vSr9PhEJoUMU/2
	 7p/u1p0I3CslP7HuZMrvHp9xTAhl6gaftoSyj/C9PuemaifMKvRYS4AMXu4H/ENWWAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/mnduCj";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2057606A699
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2057606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/mnduCj
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7255d0d41ccso1283900eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=z/mnduCjpvByfzqW16yiR0y1qOXesrbxH2hPCJFnVJst4KwlDFwwwOJogsQEDggI54
         s/jGgfvR9g0+F76ugmjyPAfnwq/Bxx8358O8jujM5O7tLeyq7PqlsNxP8jnKLV9YEM1S
         Dek0oinyiV6KNw4SIGMDZAxqc/7lZw7icpg1FTEApL+0WB+h/JmhFDA/wFe4hmb/g2Yl
         iikxbHP5+aRw5TCBqF24zIXdiMc63M1XKPF+iQ7Iq05l1JtbCiX6VfCNOYHFn40Bai/d
         ZOt4EsA6Hws5iKYgu1Ri7CgYMH2nZ4JPNmy8ETx1UshbS7rLFzxpzz9M+tliIU77MJGW
         Z/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=EAcd6uY37aVBQZT5xdkQIGZCZcgcaRM85OT/lfTTR3zXNIh/goJOrGcVZIfGCFrGz2
         YtZI2Wqhnsz+TPflvxA/13GLDORxO2D6FjMfVeuMt4GBbbYFf3wDuNgS8gs1LCqF7zxH
         Y8OYWgwxmlODBXXXHVTPDoqcTDjtKALx6iljuT0ZC/1agQV5Xn8VZLNTu/ad7+KgwzhM
         aEJHKM0hRAFmg1KGuuOsHoEo671vPtCU6964gow/vpBiu3dp03mMEM7v3O5sBol4tfdU
         lAruAdw0EtZl3wwRxnRkx2CH7W+G5vpK8gTP1HjScLN48ENnASl9crj9lO3PR6YKgahf
         pqlQ==
X-Forwarded-Encrypted: i=1; AL+hErFxnXEOOgB/kX3NnVT0fXeMJPsweDSOHjzMFimNoE1bUbgHYfg/Mu+0qPrb4mJi6MWtsHHAc4C1vn6Uqgr4jGNBMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTmdIxTh4QSc4GkEjivdII/XiwataeAGyHzClSLfVaAodciYrh
	VE0tGRcy8PJOuG/y2M535wKl9N05G79puHyxzu+5uxZDuqjNnUCORwBA
X-Gm-Gg: AZFdTZcUxEly7X1w95kKc6ikKlW3TNiACw382Y2Q0BKNr60jSn0pl1KrqgJfUAvIUGc
	D2407bu5FI4nfq0VqgzX8SmPZ0LGNBzGFq5N4MjzpTcUpg+uK1tM2WtInb8mlLXYG5Ryq+jaAKS
	uEiObKVaKPOQeG+X0AtgL40YCMYzHYeFqbStMii7AdA1cnYysDOqMaLDKvWixySJsCgKWkKlFQf
	NBRf8SNcuOmUL/pdsX5lU5t5QmD5m2wcTXDd6qNZ1zsb9MkyoS2eoN2fhD4eecnzKDNr4pDhBTE
	Cxx0QQgqX7ht14diTV3FtvOPCbdpprN+PcBJ3+wN702+g3Pjv9VZNP56f4v7upWYJEuNCR2dzyF
	4BmSZ1y7YU6cMBlMrA5HvIBoAR7fkBZ6ei2knhbpNzJ4CWTpMHr5Um9bCfTpzSVwIz4bQFeOg0Z
	GXPNUT+HVszhc3zMXEABmFHmlJnuLDBKlTvEVVjpYHk9dFuYEhBr0ULKrVtUUC9skSZeiu9Mca7
	HJlWY9w2QnXQl1atRQ/lZb71UVldmBd73Q0gN49fmHVfnjBt1yQ9ImITlCtYJaBoLd3viONQZh3
	Bsmw4wHqebIt3miH5Ms8GHc8GVpSbIPTJBmh3Ckz8uqo47piyVC19nBh5kqLHfg/VEDP8HZ4Jif
	nXGw/ubzqe8zb2o8SEKhhqmpn1w4iTPvw4GsN88zaUrUWF3UWvjEFi74QkIr5InfU2z7Pfk8lRA
	WZt8FsgMsgnc8Z
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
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
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1

