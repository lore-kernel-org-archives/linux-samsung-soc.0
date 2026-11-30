Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028871;
	b=Wl1xogY3yRMULz484L0emSOpW4jUYHIzn+dPduo5ZB5bWiITHm1hwcblgJfb/bvNve5E
	 DOjzOmDozx1lC0JcAKLIqnEnhhwlx3RHGBdFjyRbU2bHc1wmvzJtQdIzLTtL9CgP/zeUk
	 PqVes1jiMBcCKojnelI9gtdshgIf/bEDyeT4940U9hXJydGfN/ywJAe5AOV/dGRTzQFXW
	 UMYKFfhLZRmXcgn9KZZwv1qteO1cc5+fB373K5dE/PkytCzP4Nrudoq3na/9vneDTNs+D
	 JEAk10g4OYsudGRtCTe7y5HA14offVLQZZM2dHsgUrq1hoCvEKGcvx4v3/J/I8SQgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
	b=Ppyoun/ulWAdJ17N3sRPKP2HCp01k1hg2adE4cZ4co6FtAFbfTB2siWs1B3KJTgUS0EM
	 dRfDY1Heh2Ptb62m3lnoZ9kUYhV11T+R97seW/9RVak03vU8RxkzjGbcMqM6Lj2XbuPSm
	 zNW/eSuJqklJ6LtCe9d0RHQce5JFC/wakLLE4aTuN6nbioIDFUzpIFbw6+R76gFIfxgo0
	 F7SgHbcDUIXhfqWYId3ausNvavrD3XWLvqHPr47fP+wftbP5cPCpbjZPqgOFV2+u0k/dL
	 MjLORSRfy10V5aQMijJRccy4af+IpZTP2rASuDL8Kf5aX27DO6gj4q0tG8qnp6PS1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNQfx1xN;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0915F606A32F
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 08:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0915F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNQfx1xN
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15dd124bbe7so16729152c88.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028870; x=1796633670; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=aNQfx1xNOEE0l1KG/3BjKOZvph4t4tP2TUxYNPqscRw7NTqhavjGG8MnA+1HP/X/Mq
         1oN1TJ4gO0GA4eHiqYWAZXgra8gn2JcdBpp5RBgeK0hrwquGe1H5ZSHh031L0ePjztd8
         LFWYpYHF0OCzFW9qlI6KLoBOuWvzFqdQYo71Pae7/cooZya6OBqkqLe/+0Bcx9n5Rjla
         svaJJJDRhfQRYyR0gKPuKnM/ytykG44REcwwiLLpyEL6mLf/uXkzWZapsSyRp+4aDY2I
         K1Et8DLRPncKzd2iVjCyzVoPK2I93e/uCbQFZUATvj855NmBXTHn53bbEF3pls5HW1KJ
         vxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028870; x=1796633670;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=USZIcSTl1qVFE4j9jY5M/0dQKyIjR+0kjxSFn96RR+ESECLVxiCEzAx1+lcdfaaHdp
         qF2Mh+kF/81pUrXQTjNjWIDtuFgBaOjcsKxes/ouQUGp8eNl4c5zScxQCYuh5YnGg6v7
         997lLWEIKmEdrbvWsn2TO7WYhaLYvhC6iblcfilyLN74aRWJbtHxMsQJXVAFHeZXM4MI
         f/zOxivYKwOBq6gKEsHThCxW4z7gmSKr1RiBaba8Kwo3hoZtjYXNEmmWSIvGKQVVAKCZ
         Aiu/XcTcjebqKmNzJ1Whp8NCysTpvXE+Fp1rd+dcv7eOxlkbgwvRJP57gE3nUypYjJ3j
         ow5w==
X-Forwarded-Encrypted: i=1; AL+hErG6+OWAlSVQbw6zUGZsGFNyKrZ4dSmRxTO+SvBmeH2TDTxIDcRWho/C3MovsfmsIKKnOFrCKkZ++JMkL+AYzJCHMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z1wSAM8/TkT/omo4ULFdp9L9greD7dI8bYCTNub511nZtSMPK
	1lhlNkIYMn4R4/7KTP3Qieow+v4Q7nDsZn5Kqs460Y4O7Pnvz3neJDLZI+9mOxpLCTw=
X-Gm-Gg: AZFdTZfGBy9im2mqACRpNn3XVmWt+9U8Y3KwmQdd0bzDJtfbakzKYPXebcZjWhqDUDc
	MkofvJetSZJtEL/Wxze9b9a6yd9E553TqfSRKrrK4s79d7x2c/LcdGOKqTLrA3eweeX3WhK8CD1
	v93CjMe8Mr3byLFZfCTpiGQ7vxL39h1qWaCi43ofiOmwMBp7owXpRhJpceKH6MSpFGwGNHe2cCr
	XjtKdPPe1vA+jWTmRlGDO+6cQFV9WwWM9ntrDpx+O//XHroRr8rtiG1LNqvask1qzxBEl+KJPeI
	IZRIx6cwGRFUwTSKT9DdKSMMLGGfl9lV6DSAawZtAc0RCbqoo1NK0wu3wFTOpjjaMiJn9jo4xGZ
	OieOSfU8MX6EF9aOMElVftX+JD4ArJPHXI6SEfDGIji3kzYu4y4utE/n6qcnGhi/Fhby988gSSL
	KI8txmrhzlFsn3oezyjszZV8xi8+S204THH0u5QfnGqOCoVi3bj1thU8ykk3AG+vhNZNUSXAz5j
	Scnfbl4xFL6OE4BjAuE24bgwu42+6hy2HyvH5UwuF/9AWpWq+fPExoozI0YdLpyZ0Cpe2KNgjnl
	paf/xRNQ9qYeyxjnSDE7612awAqjFJzPVAel2j1g0hQD4YDEPa4j
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr30801706eec.32.1796028869711;
        Mon, 30 Nov 2026 00:54:29 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm166247121eec.3.2026.11.30.00.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:28 -0800 (PST)
Date: Mon, 30 Nov 2026 14:24:26 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 0/2] cpufreq: Add remove callbacks for s5pv210 and SPEAr
Message-ID: <aw05wvG--GElelL2@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Unregister the cpufreq driver when the S5PV210 and SPEAr platform
> devices are removed.
> 
> Tian Xuechen (2):
>   cpufreq: s5pv210: Add teardown and unwind probe failures
>   cpufreq: spear: Add a platform remove callback
> 
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Both the drivers can't be built as modules.. Remove path is unusable.

-- 
viresh
