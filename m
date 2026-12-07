Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608246;
	b=W7tw3hrKZ/MRQFPd3iKuVIs4T2GIei3ppx9RcEJKi7nwNX3hdSIu9da314CKo6NzaIjn
	 PgMWf1sogwWxTtb6JuEecmd9DQy0UkbQcYkCHMBLjoricfct5aYE5+EWnf8VhCTktea4W
	 mGDtj2pzhdcs6p/ezHjomvMStx3pOo0LMQOegDKHBm0mDBCoja4xZPE9+7qaHOPaD/ArZ
	 VTmKYJJ+PIbB7+I/tj2Pygn6qWezOEQgLKCZ3vcOleNd89tXwH1DCqS6m6tJEW5vz7R7/
	 zHXUFmra7Er/NdcI6wfAzCQwz4JrrFnNfEsVJxAfvHmZVC+RMHW1B0hfoyNr9UWYK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608246;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=moqIKjXl2Li8Z/fMAWd3jo9WxNs/TCggYw7yWLOzdHGh2eLWIY87X8PZaQG4v0PNeTPe
	 sF2aWvaWU02KYBq9LErUmVCNHU4jJJxb4UFRF5K08ojCPOzB1M6Gy/FMo4RFE0uw8yXh2
	 YOCdSkLKVagYHMUDXl4waVwwcPByvBjf1d2V2MDaeawJMOO9L646/kIm8TfheHXWb41YX
	 pvhoaCgyqrRWp8a5wQOzrY/JA2eZANHJD+XSnWyzq8WIddIdAUU0dM8LddzaUVVJrRHdO
	 h6cXXCs8EHHku9kypAEby/pkKSU+/aNEjtLc0nZheLKH2Uc+yO/5/SvNgWSsVrAEEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fyeCa3oU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE14C606A33E
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE14C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fyeCa3oU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=LVXx3qOzDARACrfn2omyuPKjzNtZxNtTHKzuis2Wa6eUsNiL5d6W3Dh0lG19z/VCi+GU3X
	FqXIvPqHks+6zM0kg8mDPjmRyQYJRxyDui1inOdQJG+lVZjPcEU5pL/FBPF6YHSulivJS8
	edzwgLSaLb3ejuhMOgdV/8rOxcpTWsc=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-331-W_vJeXXcN-mF1qLfXc0Duw-1; Mon, 7 Dec 2026 01:50:43 +0000
X-MC-Unique: W_vJeXXcN-mF1qLfXc0Duw-1
X-Mimecast-MFC-AGG-ID: W_vJeXXcN-mF1qLfXc0Duw_1796608242
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e521df962so8778981cf.1
        for <linux-samsung-soc@vger.kernel.org>; Sun, 06 Dec 2026 17:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608242; x=1797213042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=fyeCa3oUMfP4C1Njrvsw3w899gPBJUSrFg9hvQ7tijHgF+tgUeD+rC8sNeAFtZX6Z7
         AKyI8NHQAXSr42IzEct62jKAYbPH10cuPWWM6vMIIO5WVg6yTPUewsbSQ56apgPTLu0a
         Qs0HlmfJ2sGve646q4RJegzaYi8ZFOWuGbF4/XDCPhFMdMim4UZqMFxq4WJPoy3z5o2u
         IOekm04z4qvLT2kmVRXk7bkljx9GT6OgT2zVNmsd44xFtsIh27new71hnXC7ZbENKqAJ
         uzNxOM/U1KI6NGfH5J/KbNG3HkoOJOTJZLXqx4gBVEU6IuHF/GaAZWWFdnElcT/owfNd
         Rckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608242; x=1797213042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=DNr4yHW++R46uvZV2kRMQmF/yitu17api1oQZxn1UZf62Z2JGjIUuaMyAp/TgjrN6H
         PipK7ZA/Bg3ZeIdHiQrnHqX19xojpeToyMouL9bVsrxk1VB4bpMhpYbbgIa3tzwhab+i
         d9mQXvbu1m/6/BraZHcFRpEHT53XbzeQOMhhZgm0YSo+AFCWPPwt+U3gk6qQOGL9xyAX
         sbamuTxTG/Mi0x+TlH1AKCOdFGQpoIoFwWUvENsZg++92ghG6Z48WpjKILIDPycamyO1
         QB84Cvh1x+YKQmT/qcKcHx04b/MT6Q6bFABXEGu7siWcKIk8ULRjLPIDFS71T9nX2Nbn
         +KcQ==
X-Forwarded-Encrypted: i=1; AL+hErG1FUxM4VWots/qGXx91BVha2gNrc4YkgKueLbQh5aWp1CZD0iVE0dH4NepS6PYgWYCdshqT3XGi8E9YV+3UX8uog==@vger.kernel.org
X-Gm-Message-State: APuU4Z8yhJ4j5BfA0i0B79P6PvVozlF5eFEyIewDKRjKJPFlJTdfymu0
	Ed5l0/iDp0Q4BC4VIWBt7YEPaV0C/ZDiw8HqBX4J2p1s7/v+lpBSeEO+EHOOtuodeKf/3kHrZft
	xQw2H1Q8qKwA9M8fvhPLXe0wDvqf7c5l/3zoXWKVTejEzLlYMGD92jPDKmZ2H9BkTfvWCjojVeq
	Emz1E4PI0YtMDU4N7zDiNgIw6LKibhpyxm7j6DF6af033dipyw0+ZBpqQ=
X-Gm-Gg: AZFdTZea8tNf0XaEoyOH5CFmpcn7LoCXyv+YweMv6KlpfiZXxNGMUkVtzqutnpefRHN
	sS27iJuHlp1Q0IPMeLm5U6EEUshEVTOd1u4mPwIc3EK/2zphsNkpLhCz/1hxcZg8pTspZ48OD6o
	af1NTsfcleknxIt9Ds9tIjqTKviwLuP/evtVPZKh87zTM7KvVcqQJQER2x4Y4esCPMhsVuiFZxK
	/f9L3cT7nh0nMcIl8PAcB8cTOj225jDeOclOpx1+34m/onWsOJQ3QGJVAQWtEQ5mqlGC/3pByHV
	ZyUdlmCIGhz4VcvtJPBSYksfeIxuV8j1f/IZs6z7def9O5FHrvkN516X432V3ER4Cc/mzmzSsXu
	DUcPQT3omQc6sBfXjSZzNQYHKJEq88pSUh6YktbqokYLWjg93KRpNLvz9CZbYtBeNi0KkrFCX2D
	u7RyIqpTsIwRBLIA6XdEFp1fJvZaWvEDcV3gEcqECp5CvIzoiICgWgnHeo
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386386385a.20.1796608242156;
        Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386381985a.20.1796608241497;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:40 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:37 -0500
Subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=3428; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=xrWBZXfoyjbD1oK5y04fQonlH6Uh78aUN4QC68b3dhk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5+vZAXJN/51VezWWLvCb+QAzHal+59snQ/wNSvx
 Phze7loRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJYWZk2NBcse4sX2mayqoj
 FRtihQ2k70tIel6w22Wrs3dr8oGaSEaGza/TVu/aycj0guPouwOv9Y3fOnGuFyy4FLgp6TUTl7s
 cBwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
 include/linux/device.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..3d35becbc076 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -11,12 +11,14 @@
 #include <linux/acpi.h>
 #include <linux/blkdev.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/cpufreq.h>
 #include <linux/device.h>
 #include <linux/dma-map-ops.h> /* for dma_default_coherent */
 #include <linux/err.h>
 #include <linux/fwnode.h>
 #include <linux/init.h>
+#include <linux/interconnect-provider.h>
 #include <linux/kdev_t.h>
 #include <linux/kstrtox.h>
 #include <linux/module.h>
@@ -25,6 +27,7 @@
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
@@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(device_initialize);
 
+/**
+ * dev_shared_sync_state - shared sync_state callback for multi-resource devices
+ * @dev: device whose consumers have all probed
+ *
+ * A single device node can be a provider for several kinds of resources at
+ * once (clocks, interconnects, power domains, ...), but the driver core only
+ * allows a single sync_state callback per device.  Rather than have each
+ * framework install its own (mutually exclusive) callback, the clk, icc and
+ * genpd subsystems all install this one shared callback via
+ * dev_set_drv_sync_state().  Because they install the same function pointer,
+ * there is no collision, and every relevant framework gets a chance to run its
+ * sync_state handling once all consumers of @dev have probed.
+ */
+void dev_shared_sync_state(struct device *dev)
+{
+#if IS_ENABLED(CONFIG_COMMON_CLK)
+	clk_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_INTERCONNECT)
+	icc_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
+	genpd_sync_state(dev);
+#endif
+}
+EXPORT_SYMBOL_GPL(dev_shared_sync_state);
+
 struct kobject *virtual_device_parent(void)
 {
 	static struct kobject *virtual_dir = NULL;
diff --git a/include/linux/device.h b/include/linux/device.h
index 429e39f647cf..6303c99763ba 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct device *dev,
 	return 0;
 }
 
+void dev_shared_sync_state(struct device *dev);
+
 static inline void dev_set_removable(struct device *dev,
 				     enum device_removable removable)
 {

-- 
2.56.1

