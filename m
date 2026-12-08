Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720132;
	b=Y2zIJ3ruSNRjp3vFjDEEQ7tfai+3FNxD34kdiNmXu/SUrcTWJ9ECpjU4zZgXOYHLiUz2
	 WWTOt+Lwzo9qm3Oj6R5oRhlIQBuIcmz4i9JKHphXn5vAvObcMbbarwUH+N4lLlxH4ThjI
	 ZHHktkAZY/XIzfimgQ1yEzkkjIOTnbp54jHx8y5X2mlVKzRJjQIWc51YwbAlMCqzCdnsr
	 SVCfdUc/1RoTfSi2tF5Dodr3DXuXSIGtv70A4c2hGfh64gV4XaBhYjFKK4Kqaqfp/b60H
	 Hj8MgA0se09fpqhXPkdPokd6GJCf+hBKWzTEK56llEV2wOWUdNGykt/7vFNUAMrTaEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
	b=j7/NVad9avOvO1e9j7hqRvdvhoLVmTCOR2IfOPtt2EavujTzrnkXT5fSGo1Hl+Ir2Y2K
	 8urWFbWAVPB+FHGawJTkYN7QJ2hXAc5tKycCLrwJ0oZ965nrEkfwaFhkTBDNtupTzePoq
	 078JyEQ8KVsataRFlQqfxffQyjk2GbNgISxMdHsRItSesW+yJkkoCFlSIeA7nhcGTwUc6
	 bw2mK4UWVJz8JneGkp8FuO7QcXa7RNY4i0pWKdnXJhzy5X7oZk/kw33LoJhepsniSpnZl
	 hBomZLZWTgQ1d5y8SSIAFY/dRgjv9EaRAhAKi6aPfP7Ucqorr0P+N/UTKaMAQg6v2nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QOkISFSu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29E5606A682
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 08:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QOkISFSu
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-677d35fd1d2so4321942d50.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 00:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720131; cv=none;
        d=google.com; s=arc-20260327;
        b=DkmC0N5JSeVwo8JIQdcL/kMhE3/d7fEy5/gxAK5zzNCOLoKqAfirW/d1P6nAWuNt+b
         RSowh6tCVigl+ySWh9NgxWDHQFKFfnpcBhOUUaXelqodCn13s7c59LgKldiHY8MhVGaE
         MC8ad7nfFjLlsT76Z+5Ri17ft3CxPr/fIyTrHJXS8/J5lLqFn7hewUabIYokiHHRuUiE
         AXAf1xVDcPcfTuMBtVbV92pXauTyqS2xAx0jPhgYuOb3mT0ayT8kwTAiXNs4LbOnygNL
         OoaCwXQazeLW6V0t1C2ka6TobmFdlY02rvoCOhM28Xj+nA/FBdjUX96EBqv0nK1RhfRS
         m2aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        fh=CBCE7u21bAO/prOU25WSJre9BI6El5xkY01Hu5T64iQ=;
        b=gjhgMiIyXw/JkGKVwmTieMIgmfbQn2geyDnH8eD8hrK9QBqxx+VuOmDxsc7xtPvpUc
         W3O4yI5l2gS9dMee5/SSrrPo2WSWQ8xBIQdTqAZyqS0sMf32J6P1eNQyNmb+sKCjJCbb
         5xB+Hq7fMU1ujiSkjt5N+hb4KqjnRx3lrElXGNlItLvOipbIn0oDIb28wqmjoeIDbhYD
         VRu3oAwbeTNbt/XfbsmPaFL6UC+tZGRcrA6jUyWmKqswI6NRL/DGO1bkhp1hx9Sqlll/
         MJOBE2WVSmR46zVjkakQWeVl2kDqBCY8OF1u3O5Z3z6jFatFfN+noqNrlrVOwYKCXexf
         II8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720131; x=1797324931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=QOkISFSuD3ZgCymNG4Gub4XWo5zmzzCoajXcawk/QSC8dOvHGxoePR/M4jrLpcy3z9
         0Vrrn1f0/vaj2LU20dupwkuDzEc/9DVaILvg89UgFhLm7LAXgujjD21UskOTlQdeNr6Q
         EkEuMnUc/L5vBTD5ae72TWvRuGEldxl9yrkuY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720131; x=1797324931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=XvCjvcEN4aGYMw8fMrgg48kSaKQUpYhJ1mfkd1VPHQ6Ia2lFENRgLS/L3+8md4s9MI
         3iRVATC0hdbj9c8gf1Z4uEQ44DbBFKS44tVgsI2J1y1TQWIN/0bNfEx+hltflrLA7TFl
         Xr10Z2u6OS3orXyPTHK10084I56evOTyQsyeDqzra4DhxqaFx/sABAYXI+AjjiFhShBE
         fpviG+zdkwdxTebC7kd/q4NQjWgEkC28En2ndf52Zaeq1/pDsJZNhX03z7gRu/ogJBmN
         QzwVq32s0CJtynkscaHpBFjBF9SvIDkvpKi6c3Jx9So9FuoHTJHvoAFQNkBqZswuF0zt
         zUoA==
X-Forwarded-Encrypted: i=1; AL+hErEp+8iOzTFE//8wWkd3k2HSOg6INHDBcy1RBUsCZBCDMKzjnMV6vty4I9EzajyaHajQuT0g4hSNjC9SSpxuT95Gsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Sl65HXG9TA99vOjMXjAUXdz9bVADQyTwED2FKAXWGfniHEb8
	MLMuv4wOgP2ZT7LtKEkA2widDAoNi7whsNWuMHr4SGTFKL9UhApmRUwANbyHSh4weA7b91OQfXP
	WPIve58mU+eyQqXBHLNpDY3tvOoYRKCkGjFjnYtky
X-Gm-Gg: AZFdTZfnNm9YLs6p7MVL2ZX1OQgI/Hcvp5Y+PpLNrXUxU73WGn4WGQM1yIckU0UaagL
	KKtzXiAohNOTh/Jaw3YkFr3AYaT96cbTtQKpiFAQhhoAn+WeqeE15O0EDrHGL6W1wn2d/T2p+Ve
	K7AzAOb6qwTfBZVJyUn07LrrddLv4x5cvxR8OeC3hQ2A+HcAUe3LWRlYdjuU4FKRNOQH7X3Shp3
	9pI9g2aFZrP4OXdriTuc2tah92EMQe/gfnKF0g5teqvss+WEogHXFOmKXdDBXZ8Kme4s1g4FT6E
	GDJUD06vbVcs2WkiuEbZJW51oEa+1F8c6NekT+RMFwRhQ0SoXqn3B5iYI+RMNjluXfxb/vjeql/
	OGOMiG8bzKcAGSLiEOyK2HLA0DhJby2UAlxBH3A==
X-Received: by 2002:a05:690e:144b:b0:67d:bbf9:11d6 with SMTP id
 956f58d0204a3-67f7241ca97mr5192095d50.60.1796720130851; Tue, 08 Dec 2026
 00:55:30 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123072951.2239442-1-wenst@chromium.org>
In-Reply-To: <20261123072951.2239442-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:20 +0900
X-Gm-Features: Aa3M54q_QuGNNzVMpoYRvTGb9DEhXBc5Wj1TVmmU2aZUdQrj-wdIJMQE3jVoJpk
Message-ID: <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] drm/exynos/gem: Drop extra "0x" prefix in front of
 "%pad" format
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The recent size_t format string fix for exynos DRM driver left the "0x"
> prefix in front of "%pad" format around. Since the pointer format output
> already provides "0x" prefix, this ends up adding an extra prefix.
>
> Drop the redundant "0x" prefix".
>
> Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_gem.c
> index 0208c9259572..acb8def747de 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *=
exynos_gem)
>                 return;
>         }
>
> -       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
> +       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
>                           &exynos_gem->dma_addr, exynos_gem->base.size);
>
>         dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exyno=
s_gem->cookie,
> --
> 2.56.1.831.g720f3f5937-goog
>
