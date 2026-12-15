Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317793;
	b=JFzDXmm6hnbSBRTMyVuy0G2jBnDHGUSgWGeiPinq0u7CMfPGpLWc9kwQXgtwoJxVjNRM
	 CBhyZcdbvBPBcxFtjjjdD5590T/hiMMY5P92AelxOeRCB5kYKFI4H4qQmLyt07+6740fZ
	 woY6R+KenALJa22zTr8FQvM1mVANWVBNNRyzUN5y4yA5KWdODfgoMTnFygpAAlQraOiS9
	 XlplZg+0aSkgsobc1Ax4XM6P4IMQAQfFe8Zo2CCdR4xzwOJSkdqD2xs+e51uTcLZ4Sa7j
	 I+hj1et7b/Mpt8MZttpP86KaxmvDGNE9ePP6CXmi8DKv3nG4EC//ayZA3JcVO2KxjpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yECBi3/nNuIQG2nauoFb+mOIDJnbEN6oc6cBDY638vw=;
	b=toN/K7NQMM3StOkwgJF+XXWEjaHoCPTmUU7glA17q7qBeSik5bR4QyF51Tml4FNfIhFG
	 PrBMrwmf2P67LXujAZ6I/p7XBWZflvYRzx8ige3wRih8aUmOGDoTzza7UdeMX3vDSS2m7
	 qIYdIEyllMth7K+HM/cPRk2BxK2e5SrKdEcjHv2taKnDWVwe4csyMDfzNUH/QZJMOHBkc
	 3R6VfOAlahCkBZ+S8Nox/4bqTaPoRGIJf9fPEu+/OhGHSqxnR/jUrTZhxp5NhnndCVOOV
	 mZQgn6A9WGVl7ISOmwM4D6u370iWSLAgnUkd2Tv6n0GrExO8x/5cmqcywNeB4ZryNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQjPq2U0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41828606A31D;
	Tue, 15 Dec 2026 06:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQjPq2U0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1F41F00936;
	Tue, 15 Dec 2026 06:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797317792;
	bh=yECBi3/nNuIQG2nauoFb+mOIDJnbEN6oc6cBDY638vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rQjPq2U0EgLLRhYF5A8gjvs59uovbbFWfpj2GXuklnx3ThzIHYOEtDUfyi8+y4iS0
	 DtrOid+YJEmPhGs8hnKXN7giddRUeXy8jHIFlA/VBSpLP6TIzzuv7MjTRwbcHerC0w
	 y61/s8Dx5FlWmTAVUCtmvC+TDnPsqxTajNl10+7U=
Date: Tue, 15 Dec 2026 07:55:32 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>,
	Marek Vasut <marex@nabladev.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: Re: [PATCH v4] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <2026121524-zebra-bullfight-70ba@gregkh>
References: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>

On Tue, Dec 15, 2026 at 01:11:14AM +0000, Thinh Nguyen wrote:
> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit, skip_phy_init and
> gsbuscfg0_reqinfo.
> 
> Replace the properties value in struct dwc3_probe_data with a
> fixup_properties() hook. The core calls it after reading the DT
> properties, so glue drivers can set properties that DT does not
> provide, or override DT values, including clearing them, to correct
> broken SoC settings. Convert imx, ls1028a and qcom to the hook.
> 
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Tested-by: Xu Yang <xu.yang_2@nxp.com> # dwc3-imx.c
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Acked-by: Sven Peter <sven@kernel.org>
> Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Reviewed-by: André Draszik <andre.draszik@linaro.org>
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
>  Changes in v4:
>  - Rebase on Greg's latest usb-testing branch
>  - Remove DWC3_DEFAULT_PROPERTIES from the new stm32mp25 glue in
>    dwc3-generic-plat, which was merged after v3 and broke the build
>  - Mention skip_phy_init in the commit message
>  - Collect tags
>  - Link to v3: https://lore.kernel.org/linux-usb/a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com/

Yeah, that worked!
