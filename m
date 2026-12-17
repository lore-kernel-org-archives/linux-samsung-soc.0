Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496740;
	b=KJsWnSrUfxyq2L/oVW2KAc6gJwCPDtgF0fkitj5AHFeKqdQxzMz1tWjayKv9ElGcazfa
	 L4l7arsqbYO/ZqejVlFbHAK2jg6R1mK6XLTtdYDB02DNPdXzMcRGywrZzFpSa7R9Qafkr
	 WR6I5C4WFn0/tdMZ8dc0G1DpYrD1fipjTZoMXIglBvjxu0VbuFTUfjQfkF5F0tsbDpWTN
	 EpKx2J828npL1mE0aLE6VcWbvBRJU0qBPse1oeyANuJZq9sx57WC0fNclDTZWvDWODFh1
	 egEi+LJ+RUa2GSXK1Yu/UTaSe8i0SvJUUmniEuEtRR8TwEr6VVE2SVOtT5XSjmemSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
	b=wXSEEEtb7r2wsJBCpO0CLr3+qLaGH0NzAkur7MpBKkQ+CorN3tpp8YrzQrilP+a87oh5
	 YQpQTER0AgYCO1Iv/o6OSsC48JJgP3rO3y9g/u6SziBajgyUOLd0rknM/JZHRs/u/ENQB
	 /XJtmynaug+OetwRAlS/JF7gk9W4W6E1vVYp4tHOo//nr93q8QHesv08YT22dcjyTkGxU
	 meQ1XrdtG5f6Axi7YASerAVqlE2HCwDrfN+J5vzM6oAuVL7QjV77qj3lztDwmxbVYsbJ8
	 HGWTAHarOXxr6DXRsy6WZ1DHGbT7zNr4sVqLnHV+oI2tpr6Xj0WDEbXm9qxpjDKrsvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bc3u0izY;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2E4606A6A7
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2E4606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bc3u0izY
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3929085e9.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496738; x=1798101538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
        b=Bc3u0izYBksOt3bqH1fAya4kFyTVuHiWFge4c3HnzkQUBlRdvhhaylqQhCt2XNQ+7x
         nluB3+dnJt69yffdvTfrF+HaP013hrW8KtiL7tnezmXrdmVr3cBmSUcDc23H8nhKdRcr
         RvkMih8MilzlPNPRcv14M9JMiZZQLMfWK4paIeHAfCu7v2Zlv84LEBIzz91LWeNVJmpm
         2Hf04hZNm3M68EWDb2iwulTorOpb0Ab1TaiWeBvZCC5l62dukQ05/kN2WrhIOpdONQyT
         uIMekcUShcoHbFCLR9QMKCMrVwrVjuTV92UPLv9AIo07XSTV20KVTSP1RbR5o0NYgAGN
         feHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496738; x=1798101538;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
        b=Yjnjd2x8JQaNCs4AcR8DbIY9fFK00p3RGDAI9EMCw4nKFNv3Nt5gh7M2Rhpo8nE1T9
         VqzVlxLKbVE9PmYqc5wDYh26ifddg/Yb7sv67q+gQ7BO9Jcm2CmUEmMZnwAXktVZTuQC
         p3gA2xJMJTkzltUiIBQr94rRqr/L3DATXvanVPWjcoarICRW9IkhwC1SBemGFtDnjb+H
         7NvejtBUkstMmagHWLXibAn5HfnntvQE7pFNGbI8Y4vXGptpLYxUYMlx9lbMSmOLR1qy
         aEziKVA0hptIhxM/daeniNkT2tiQVbYOjreCiFV+VPp4D2BZp+v4NZ6z3CTwIZ9pt2fz
         1ljA==
X-Forwarded-Encrypted: i=1; AL+hErEeLbHmANBsCfKNLpHxTjZO9cZA/Vz/38b0lF5SLszu0iPbcwUvABXwe03EpNoDSkrboFkFK64vQzeB/+yO2cbfjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYIiX1J8WrEV80aRjMPxfwUzS+7UwjJqrCpBZUnrTvjJRcuXKR
	btD8mRjJjr/4L70yRztzvC8qVC92KgQ6Ab7jtDZjb0ISFXKHVnPloW1gr8rcO2P9MowNg0ahp5C
	/scLb
X-Gm-Gg: AZFdTZfgjRaJS/J070GZnKgqWbmdBJHFooE8NO/x7tJoat7rcFSbLXMeZPMF0+wOkZ8
	CfKjMtNTrjCPOP4J0prX8HOkL+mCdJHOJbqCggDUXL23xxDXVN9BbsSje226YfzIbULGLX0bzP7
	eC/Qq7Dnmjo8Z6ZaFI1dAz9aW5SziElN7a1RDwM6u6X7bsnTsCCkaf75mKE+p53kbYUntLeXZRp
	HEmpVDoMuOlcLZozyrAYnGhVbdJrnR9gM7U04i31tXTRWqkzt91+nTI6xj9btQ/pbsohND8xb5f
	2lMLbnsbqtpKNVKJC+3vQGKCFYJ2J5SW5uiXbv5416x0MOcZVWx47qaX7N5bfEyGfFXQDtyz3BE
	lFJeCbYuUSQSFC8MoJP8ge+nRVAZ6+IoX4Auk+dWo8UVgrdf0UzBGlq/Pi1PsKcdqgLF64U/Mg/
	nT9nw3zogtb3LkNyU1qVT38Kk2/ztvscco1PgzmDYXhEghFvPgL6/WpYFAfdvUxGxbK2Hw3XCh3
	kpsaC1ABrR6UxX4kfQXZtI+wqG7+qjPuLQcYyBAPNO0BM08wUPxewI8Ahw1r2OTqarnzOq73f0z
	yM+BHcXEerIpnwGt6npT4OByiLNLAt2M+0XWuRhaP68HoHayT/23QowpveL9sWIgPTNd2ZQazP5
	jzkfolyFWuHp8MBLOcd54TWmU7PqJCA==
X-Received: by 2002:a05:600c:4283:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bd9900e4d2mr37124915e9.12.1797496737499;
        Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm239253f8f.6.2026.12.17.00.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Message-ID: <a7540851-bff2-4982-bf7b-203585d65711@linaro.org>
Date: Thu, 17 Dec 2026 09:38:55 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 09/11] drm/panel: read the panel orientation in the
 core
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Panel orientation describes how the panel is mounted and comes from the
> common "rotation" DT property, yet each driver has to parse it and hand
> it back through get_orientation(). 24 drivers carry an identical copy of
> that code and the rest silently ignore the property.
> 
> Parse it once in devm_drm_panel_alloc(). The callback still takes
> precedence until the drivers are converted. An invalid value fails the
> allocation, just as it fails probe in those drivers today.
> 
> As a side effect all panels honour "rotation" now. Among the in-tree DTs
> this only changes the Motorola Mapphone panel (panel-dsi-cm,
> rotation = <90>).
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c |  5 ++++-
>   drivers/gpu/drm/drm_panel.c     |  9 +++++++++
>   include/drm/drm_panel.h         | 10 ++++++++++
>   3 files changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index da0b16f25ac4..91a0d4ad409f 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3392,7 +3392,8 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback.
> + * Orientation is obtained from panel's .get_orientation() callback, falling
> + * back to &drm_panel.orientation if the panel doesn't implement it.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3405,6 +3406,8 @@ int drm_connector_set_orientation_from_panel(
>   
>   	if (panel && panel->funcs && panel->funcs->get_orientation)
>   		orientation = panel->funcs->get_orientation(panel);
> +	else if (panel)
> +		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
>   
> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5..a858c77ab03d 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -895,6 +895,15 @@ void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
>   
>   	drm_panel_init(panel, dev, funcs, connector_type);
>   
> +	panel->orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> +	if (dev->of_node) {
> +		err = drm_of_get_panel_orientation(dev->of_node,
> +						   &panel->orientation);
> +		if (err)
> +			return ERR_PTR(dev_err_probe(dev, err,
> +						     "failed to get orientation\n"));
> +	}
> +
>   	return container;
>   }
>   EXPORT_SYMBOL(__devm_drm_panel_alloc);
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index d9059a9606fc..23170f806ded 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -236,6 +236,16 @@ struct drm_panel {
>   	 */
>   	struct drm_connector connector;
>   
> +	/**
> +	 * @orientation:
> +	 *
> +	 * Orientation of the panel, used to set the panel orientation property
> +	 * of the connector. It is read from the "rotation" property of the
> +	 * panel's device tree node by devm_drm_panel_alloc(). Drivers can
> +	 * override it before calling drm_panel_add().
> +	 */
> +	enum drm_panel_orientation orientation;
> +
>   	/**
>   	 * @list:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
