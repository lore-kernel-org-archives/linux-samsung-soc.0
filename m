Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751425;
	b=Z16nL0tZjPo+F7cO9LYWwBR6oVn3vY3d1PAq4EoovFzF8O7KuhjXqTeA7J682jtPtSaC
	 jjltUzD0cUGOCgQWaNG0mAFWa53uGUDMv3MzcbqTOt+1NgQfIHBoRHj9dANnZgwYwiIR7
	 o9cmKB9ZHwzAkKqjLFiy+sHfHQ+wK4TekBtgPY2vsGFvf8ZlN/cQbzyBoSDsleU/hJgtt
	 22Q5bGMuLjvh5ohMH85QwoB+bjddx/J+0+W6oxzjm/eHW8lrwYFOgzyLN2mwfzO3jPsU9
	 Ltkf5hvgpYA1tcY9V37x6yFewz3vHou6YueF4jt20XGYYOx4dn1uAz9zUTz6t05dyWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
	b=b5HchV+7Q6/9h8iiSv0/6cREpI6apgH+B2kwnPDP/VUUfynbCluRzpl2dBTG3Js7RTpF
	 +UBnnXXLYz2mM3tu12vLJW+A7vYsd5dOZrfedjuFwVR/Xi6TM5HpocoUSm5KOJWu0SxWi
	 jHRbQHPTAa9ZIKgAaUHuiNuCdQn16S8M1kO9DbBxigjQyvEfIcUteHjN3lwslVnh0oyDG
	 W19k/hJ/kLt1OWCeIhu2Ok7SpfqisbS6IoqN8AXi56HokbcSPce7FSGpVOr2AALwNDNnL
	 xoSw1XzGDMaFFBXxiOuI0mX8Q/BF4uFZN9XgQ2VB2HefGu+QFv+P5+csrqaLlQCidJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4245606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 20 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so8751187b3.0
        for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 23:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751424; cv=none;
        d=google.com; s=arc-20260327;
        b=mrsmHsZ/v/MXagmcgPVRObABmd7a3hRILQaR7UvpAXZyu34GgFB+48Y6QZT60zuR9V
         xZqbyeLeS+or1A6lWXmnzt6dmH9AWA3SkdkNBzeqg/+yRJPG5Fy5AGbhZXtOjGMYIT2C
         3Bf3mkRq3W4VM3Gf/wa3Uq/LCT6Kogxs7zBl0dVOwLrOtF15ujpyzoRQQm7Qwvx+4Txt
         8yeLw2hFrYxMx3pKiZh592C0AzwicuH8E0HC3ra6hH4gkg7lWMoe0Ovmh3Lf2P3pL01r
         AnTVU0Y4RDXak4QlSyK3cRiMXPgHixFzqQeBX3aRAwb4C5TK5Mq3vDxayEKVpehx2y1+
         UG5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        fh=LOOiQ9874BK66TpEVVlbjy/zVTyz9iBUvcT1B4Gp2ZY=;
        b=hfO/T9J9yxX/V3YucIdgBX7GW9HaX89pDispzZg4dzR6oR4155aCyKWNWlaI7uXOwq
         sJr9hzX3eM6D+QNYETIdejb/oivGwEn+YqNoPSrDuMceOqxsaL14vJA60nuYoYhl5yYx
         rAlnHypGhhgk3GKbr2Jtwu0WoSQf7t9+rRIsaeGFhPrFJJmB1wKgKcl73weE0Yw9eF2f
         FBrxTFNM/TQW0gP5QvgIlVyfzruGMoXWMXQMSBsOo4+5mef3zDGoYjDvcOyLlZEDpU0L
         lyN1NfoAJL9kxQ272ZvFt3GXvbvUVwjRqB0ZUgeJEDLiBaCK16bF45PTY6vjhvaRMDLT
         ZdWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751424; x=1798356224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=MCpQX3g3Ay/dGM/soGmCbO8BQelFCCRRo+LERrkrs/7PCmfD9vtO0QbShPZvgdIEAE
         qRsK+BqqGNcB377JHKvZaRo4VjPZ/6C8CzZ2u6ADNz3vHAyyasYA0Zu3RlbyybyqF/FD
         UaBZcDoaY7kLKsZtMj0yXVlVKr/BwPXmGVv6ktsSgh/T5RnSYfj4JLefl/NoXP/rJbXG
         BmylIBYMqJ0iOVpDMoB5XMdBcEakSDaR+hJY0s9snscDCRdRuSk/WrTVu02/cR+GcQeJ
         SPrVCoY45XQYdmJUpD1YwoM55e0wkDbJSasjxVJ7cX8m72QiLlnZ211eHt+dDD6CRLmE
         CB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751424; x=1798356224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=GGdQBpg0R4L8mBAL1p13V/hNyw3UsHQ/QZ9w5VfzNOtvrWquE7FtB6yZvbRcA/YeZB
         n1aVAJo5msHFLjb4dAEEcqVmSqBhkwdX4hijPYKuc/XGa7rlV2GyHmaKOj3X6hM8Z68b
         vE+rhcHzwX09upSrgYOkFmuI+sKpz26kGUuWDE3svmlipkpRXY9hS6ng7XsDpgVPaYlC
         7lozDThkgh4pR6CTwu2mdf7/7a6VjM7kFIRpqh9wYVfBq5VZ3gKHibXnb7t1ZetlkO6w
         Ujr7IoIb6hzKUD2EiXfivzxv2F3T6uYjQ4MWBbukjb/poOeA/KW9bKnWO0j/VumLm2yD
         4FfA==
X-Forwarded-Encrypted: i=1; AL+hErGNgYdW0qMRG2+f5vn62yJyrC+dTPe5w/FqRgf0aKBtbbzmB5LmHg/ah6DmnOmBzuZZ/4OUfk/7stAI/Gf3RLYlUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbz7zybNcTeC3a7I+G/dHoRXEaVcClO77QS2lljtE1aKkZZ7Nr
	sGG1Wh1kfht1CfsEBmZj5lhscMOwzZ6gbslwW1vdOkFUf2DaC/CLwkuvFeLQIklp2/YXGZ/FiRA
	W71frsCV9hU9/Pb9jQXlp8AGOKuJ8YyY=
X-Gm-Gg: AZFdTZfX78VA0MW3g/E/wndjGJWifyxjUJh2XIgWwVvXIjVV8SaBU9UtGuftU0tE/wB
	JHEfrDGbXSLB3zJHlDvwhNP9FYAmObBpKSTTp5cOdSw7RfFfhJO+oWdSbP5IoVSNQE9loBkWmeU
	mm1r7VdazgdlANXrXaUym2XscP8rVAzVL4SMkn+ubzBZ069Na7dfkKiP/VjrsAaWTcaSx2MfngN
	WKV3rr5VcF+PboHG9uU4SNnw8fwExsCD8BXDSCxkTSlklVHDeYKl+sINdOjrcmwRG0Kj83zk/sG
	DCe3Z94cG1OKtFyc9wVVCFQkW+9ZTuzMsO2eQ9ccBJQlx5iygtPM7OpHLclzTDrmJQuOUSrlhal
	NCjifLjnki60wWp9+cy9mM8LgHikpM8N0vC+bW+7Ul1l/ouOBSYoWsDfNxqUzKiWyGVDDQSgx7+
	k7v9Uq
X-Received: by 2002:a05:690c:a845:10b0:8b4:e6b0:920b with SMTP id
 00721157ae682-8b8e327839fmr8710807b3.6.1797751424120; Sat, 19 Dec 2026
 23:23:44 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218164128.4065204-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:31 +0800
X-Gm-Features: Aa3M54rZ_4OJjVSw9nebCSB97piJooMNq4QFTTzVIM865G1qwSPcv0cD-8bOc5s
Message-ID: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> icc_node_add() can invoke the provider's set callback to synchronize the
> initial bandwidth. The Exynos callback updates priv->qos_req, but the
> request is currently registered only after the node is added. This makes
> the update fail and triggers a warning about an inactive PM QoS request
> when the provider is probed.
>
> Register the request before adding the node. If registration fails,
> destroy the newly created node directly, since it has not yet been added
> to the provider. Keep the existing cleanup for failures after node
> registration.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS=
 error path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/interconnect/samsung/exynos.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect=
/samsung/exynos.c
> index 00c81b7..107f5a9 100644
> --- a/drivers/interconnect/samsung/exynos.c
> +++ b/drivers/interconnect/samsung/exynos.c
> @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
>
>         icc_node->data =3D priv;
> -       icc_node_add(icc_node, provider);
>
>         /*
>          * Register a PM QoS request for the parent (devfreq) device.
> @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
>                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
>         if (ret < 0)
> -               goto err_node_del;
> +               goto err_node_destroy;
> +
> +       icc_node_add(icc_node, provider);
>
>         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
>         if (IS_ERR(icc_parent_node)) {
> @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_=
device *pdev)
>
>  err_pmqos_del:
>         dev_pm_qos_remove_request(&priv->qos_req);
> -err_node_del:
>         icc_nodes_remove(provider);
> +       return ret;
>
> +err_node_destroy:
> +       icc_node_destroy(pdev->id);
>         return ret;
>  }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
