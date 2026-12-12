Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121347;
	b=zn8Wxou23SgXuA84zuCIrB++jjUbprEOC03SZJBz0Eiu/RXLiHR+4V1EuRMXAZqPZrKW
	 IfeYcZOKz+00mg1gEfy8nemfMgDEYGcF7YnnznXzRqNhu86oCNNuj2EeT+cKw1F1qiFg9
	 2DyvCyqw1vMmntLw8Uliz0diZVkFrxc2S/8j2IhNzxAv3des0P3/P74+1ISYRy8mVeM7w
	 oGTqdZz3oqrS0DgxsT9hNFNQVHZa4uigX+dFupK6Fu4AEqjYJudGpVLV2Ri0yrbFgJCKb
	 qhvoGQoAKuDCKw87uMvURb/Np0NHzUJh3R6naB9w2VOKOMGeAXL2yMjX8rjEmsNcPrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121347;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=ot5cFzT0zQPdiKNPqOOCYcugpdHYSJd1oYGdp5niWrA=;
	b=S9Neoy2+3/keeFTkmAdQJq1Y+kZL8WKVfbkAX9FWsFuNEDt63Zz5hVlQcp7e7Yn4yHjE
	 SjVYt0ojVpAleQLfF1znJaEg35tQQU3/VGDcgQm5eeoEsuBcy0i2gwsU1Ig/cHAOG5J9d
	 L62h9vk1KOqmgSIX42Bgnh4IDMlCM4VGNTaX1tgjFr5WULgPsxYss5opH35moPsOVXY6T
	 4bCnhGIY9a4Nb7lC9BS4XKu2UOmeRubVp0cjsIfzbsgaLAqfA18w3b05MPDhMIhbVhn8O
	 om/ASY5ElAaIUMHuA0oVLuS/exTc5ZbGMfDM75k9GI0gJTEe8zOw/VSkWPAfNip/yhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y3y4NfzF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA3606A31D;
	Sun, 13 Dec 2026 00:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y3y4NfzF
ARC-Seal: i=1; a=rsa-sha256; t=1797121312; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bse1xSci/R2GyJjpf4EQhcZDrGKn+mYD79GmounHqzLrsKX+4nX/BL6o7CM1VirwM7p63Jn3OGi1jPE0SIhDYynqHF59VTKCehsq7zaV4I+EdeO5paMJsXnTsv1xlVBUAU4kPChlmCpNIWogqOTLfXXVAV8K5iUmZ3+gE+1k0j0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121312; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ot5cFzT0zQPdiKNPqOOCYcugpdHYSJd1oYGdp5niWrA=; 
	b=h4nOhZPjOxMf0l9Mfdurdp35H2crRx4prv0luenwr2PTROHVKh0cQ97vXFrnQ3dIaFSmRplGidHlV6lQB+Cih2TbsPrTeEMAk0dLGW+0Z7GEwfQI2TJjjGaIj9gmIIeKuWaYGIhU8fGbVLbGHcHLGykFaj9n7me+PLgXGJzuw4U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Y3y4NfzFRe6RCjOfUZKu2AkvzwcDOO4iJDf1+4oqNwIPdtI+XgkaRQzfYllAQYHkAcMn134vHpOvMUE+aRamQRil+rodFrmFqSUSEpfrPba6206d1bNhxgsIACrsi6BMPgZtg/U/FNT8ZMDyo7d18351TqakoK001UprLuRXHBk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=ot5cFzT0zQPdiKNPqOOCYcugpdHYSJd1oYGdp5niWrA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121308458614.8004370946367;
	Sat, 12 Dec 2026 16:21:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 857DDDBA306; Sat, 12 Dec 2026 16:22:24 +0100 (CET)
Date: Sat, 12 Dec 2026 16:22:24 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Peter Griffin <peter.griffin@linaro.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Heiko Stuebner <heiko@sntech.de>, Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>, 
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, 
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>, 
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>, "imx@lists.linux.dev" <imx@lists.linux.dev>, 
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <ax1mljXq2jbqGy4k@saturn>
References: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kuj43dx263qdcbt4"
Content-Disposition: inline
In-Reply-To: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External


--kuj43dx263qdcbt4
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
MIME-Version: 1.0

Hi,

On Sat, Dec 12, 2026 at 02:10:36AM +0000, Thinh Nguyen wrote:
> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit and gsbuscfg0_reqinfo.
>=20
> Replace the properties value in struct dwc3_probe_data with a
> fixup_properties() hook. The core calls it after reading the DT
> properties, so glue drivers can set properties that DT does not
> provide, or override DT values, including clearing them, to correct
> broken SoC settings. Convert imx, ls1028a and qcom to the hook.
>=20
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Tested-by: Xu Yang <xu.yang_2@nxp.com> # dwc3-imx.c
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Acked-by: Sven Peter <sven@kernel.org>
> Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Reviewed-by: Andr=E9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  Changes in v3:
>  - Rebase on Greg's usb-testing branch, which has patches 1-2 of v2
>  - Remove DWC3_DEFAULT_PROPERTIES from the new dwc3-rockchip glue
>  - Link to v2: https://lore.kernel.org/linux-usb/cover.1796406074.git.Thi=
nh.Nguyen@synopsys.com/
>=20
>  Changes in v2:
>  - Convert dwc3-qcom skip_phy_init to the fixup_properties() hook
>  - Collect tags
>=20
>  drivers/usb/dwc3/core.c              | 21 +++++----------------
>  drivers/usb/dwc3/dwc3-apple.c        |  1 -
>  drivers/usb/dwc3/dwc3-generic-plat.c | 19 +++++++++++--------
>  drivers/usb/dwc3/dwc3-google.c       |  1 -
>  drivers/usb/dwc3/dwc3-imx.c          |  9 +++++++--
>  drivers/usb/dwc3/dwc3-qcom.c         |  9 +++++++--
>  drivers/usb/dwc3/dwc3-rockchip.c     |  1 -
>  drivers/usb/dwc3/glue.h              | 10 ++++------
>  8 files changed, 34 insertions(+), 37 deletions(-)
>=20
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 9fbdc6193e88..f5a8f9040ce9 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -1735,27 +1735,14 @@ static void dwc3_core_exit_mode(struct dwc3 *dwc)
>  	dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_DEVICE, true);
>  }
> =20
> -static void dwc3_get_software_properties(struct dwc3 *dwc,
> -					 const struct dwc3_properties *properties)
> +static void dwc3_get_software_properties(struct dwc3 *dwc)
>  {
>  	struct device *tmpdev;
>  	u16 gsbuscfg0_reqinfo;
>  	int ret;
> =20
> -	if (properties->needs_full_reinit)
> -		dwc->needs_full_reinit =3D true;
> -
> -	if (properties->skip_phy_init)
> -		dwc->skip_phy_init =3D true;
> -
>  	dwc->gsbuscfg0_reqinfo =3D DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED;
> =20
> -	if (properties->gsbuscfg0_reqinfo !=3D
> -	    DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED) {
> -		dwc->gsbuscfg0_reqinfo =3D properties->gsbuscfg0_reqinfo;
> -		return;
> -	}
> -
>  	/*
>  	 * Iterate over all parent nodes for finding swnode properties
>  	 * and non-DT (non-ABI) properties.
> @@ -2377,7 +2364,10 @@ int dwc3_core_probe(const struct dwc3_probe_data *=
data)
>  	dwc->regs_size	=3D resource_size(&dwc_res);
> =20
>  	dwc3_get_properties(dwc);
> -	dwc3_get_software_properties(dwc, &data->properties);
> +	dwc3_get_software_properties(dwc);
> +
> +	if (data->fixup_properties)
> +		data->fixup_properties(dwc, &dwc->properties);
> =20
>  	if (dwc->sysdev_is_parent)
>  		dwc->sysdev =3D dwc->dev->parent;
> @@ -2553,7 +2543,6 @@ static int dwc3_probe(struct platform_device *pdev)
> =20
>  	probe_data.dwc =3D dwc;
>  	probe_data.res =3D res;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> =20
>  	return dwc3_core_probe(&probe_data);
>  }
> diff --git a/drivers/usb/dwc3/dwc3-apple.c b/drivers/usb/dwc3/dwc3-apple.c
> index 035aeeb05dd8..cfb1f6be0583 100644
> --- a/drivers/usb/dwc3/dwc3-apple.c
> +++ b/drivers/usb/dwc3/dwc3-apple.c
> @@ -181,7 +181,6 @@ static int dwc3_apple_core_probe(struct dwc3_apple *a=
ppledwc)
>  	probe_data.res =3D appledwc->mmio_resource;
>  	probe_data.ignore_clocks_and_resets =3D true;
>  	probe_data.skip_core_init_mode =3D true;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> =20
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)
> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index ad0906582505..9c7762be3899 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -33,7 +33,8 @@ struct dwc3_generic {
> =20
>  struct dwc3_generic_config {
>  	int (*init)(struct dwc3_generic *dwc3g);
> -	struct dwc3_properties properties;
> +	void (*fixup_properties)(struct dwc3 *dwc,
> +				 struct dwc3_properties *props);
>  };
> =20
>  #define to_dwc3_generic(d) container_of((d), struct dwc3_generic, dwc)
> @@ -137,12 +138,10 @@ static int dwc3_generic_probe(struct platform_devic=
e *pdev)
>  	probe_data.ignore_clocks_and_resets =3D true;
> =20
>  	plat_config =3D of_device_get_match_data(dev);
> -	if (!plat_config) {
> -		probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> +	if (!plat_config)
>  		goto core_probe;
> -	}
> =20
> -	probe_data.properties =3D plat_config->properties;
> +	probe_data.fixup_properties =3D plat_config->fixup_properties;
>  	if (plat_config->init) {
>  		ret =3D plat_config->init(dwc3g);
>  		if (ret)
> @@ -220,16 +219,20 @@ static const struct dev_pm_ops dwc3_generic_dev_pm_=
ops =3D {
> =20
>  static const struct dwc3_generic_config spacemit_k1_dwc3 =3D {
>  	.init =3D dwc3_spacemit_k1_init,
> -	.properties =3D DWC3_DEFAULT_PROPERTIES,
>  };
> =20
> +static void dwc3_ls1028a_fixup_properties(struct dwc3 *dwc,
> +					  struct dwc3_properties *props)
> +{
> +	props->gsbuscfg0_reqinfo =3D 0x2222;
> +}
> +
>  static const struct dwc3_generic_config fsl_ls1028_dwc3 =3D {
> -	.properties.gsbuscfg0_reqinfo =3D 0x2222,
> +	.fixup_properties =3D dwc3_ls1028a_fixup_properties,
>  };
> =20
>  static const struct dwc3_generic_config eic7700_dwc3 =3D  {
>  	.init =3D dwc3_eic7700_init,
> -	.properties =3D DWC3_DEFAULT_PROPERTIES,
>  };
> =20
>  static const struct of_device_id dwc3_generic_of_match[] =3D {
> diff --git a/drivers/usb/dwc3/dwc3-google.c b/drivers/usb/dwc3/dwc3-googl=
e.c
> index 67eda7f0d528..213c03048aa0 100644
> --- a/drivers/usb/dwc3/dwc3-google.c
> +++ b/drivers/usb/dwc3/dwc3-google.c
> @@ -440,7 +440,6 @@ static int dwc3_google_probe(struct platform_device *=
pdev)
>  	probe_data.dwc =3D &google->dwc;
>  	probe_data.res =3D res;
>  	probe_data.ignore_clocks_and_resets =3D true;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)  {
>  		ret =3D dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> diff --git a/drivers/usb/dwc3/dwc3-imx.c b/drivers/usb/dwc3/dwc3-imx.c
> index 64da121a8f76..396d76311120 100644
> --- a/drivers/usb/dwc3/dwc3-imx.c
> +++ b/drivers/usb/dwc3/dwc3-imx.c
> @@ -192,6 +192,12 @@ static const struct software_node dwc3_imx_swnode =
=3D {
>  	.properties =3D dwc3_imx_properties,
>  };
> =20
> +static void dwc3_imx_fixup_properties(struct dwc3 *dwc,
> +				      struct dwc3_properties *props)
> +{
> +	props->needs_full_reinit =3D true;
> +}
> +
>  static int dwc3_imx_probe(struct platform_device *pdev)
>  {
>  	struct device		*dev =3D &pdev->dev;
> @@ -265,8 +271,7 @@ static int dwc3_imx_probe(struct platform_device *pde=
v)
> =20
>  	probe_data.res =3D res;
>  	probe_data.dwc =3D dwc;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> -	probe_data.properties.needs_full_reinit =3D true;
> +	probe_data.fixup_properties =3D dwc3_imx_fixup_properties;
> =20
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret) {
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6..d9f7bfcdc0cd 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -687,6 +687,12 @@ static struct dwc3_glue_ops dwc3_qcom_glue_ops =3D {
>  	.pre_run_stop	=3D dwc3_qcom_run_stop_notifier,
>  };
> =20
> +static void dwc3_qcom_fixup_properties(struct dwc3 *dwc,
> +				       struct dwc3_properties *props)
> +{
> +	props->skip_phy_init =3D true;
> +}
> +
>  static int dwc3_qcom_probe(struct platform_device *pdev)
>  {
>  	struct dwc3_probe_data	probe_data =3D {};
> @@ -796,8 +802,7 @@ static int dwc3_qcom_probe(struct platform_device *pd=
ev)
>  	probe_data.dwc =3D &qcom->dwc;
>  	probe_data.res =3D &res;
>  	probe_data.ignore_clocks_and_resets =3D true;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> -	probe_data.properties.skip_phy_init =3D true;
> +	probe_data.fixup_properties =3D dwc3_qcom_fixup_properties;
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)  {
>  		ret =3D dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-roc=
kchip.c
> index 25bf2794c1fc..b7ee8593c079 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -140,7 +140,6 @@ static int dwc3_rockchip_probe(struct platform_device=
 *pdev)
> =20
>  	probe_data.dwc =3D &dwc_rk->dwc;
>  	probe_data.res =3D res;
> -	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
> =20
>  	return dwc3_core_probe(&probe_data);
>  }
> diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
> index 6c27cedadf66..a3c8d339f050 100644
> --- a/drivers/usb/dwc3/glue.h
> +++ b/drivers/usb/dwc3/glue.h
> @@ -9,10 +9,6 @@
>  #include <linux/types.h>
>  #include "core.h"
> =20
> -#define DWC3_DEFAULT_PROPERTIES ((struct dwc3_properties){		\
> -	.gsbuscfg0_reqinfo =3D DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED,	\
> -	})
> -
>  /**
>   * dwc3_probe_data: Initialization parameters passed to dwc3_core_probe()
>   * @dwc: Reference to dwc3 context structure
> @@ -21,14 +17,16 @@
>   *		be ignored by the DWC3 core, as they are managed by the glue
>   * @skip_core_init_mode: Skip the final initialization of the target mod=
e, as
>   *		it must be managed by the glue
> - * @properties: dwc3 software manage properties
> + * @fixup_properties: optional hook to set or override properties after
> + *		the core reads them from DT
>   */
>  struct dwc3_probe_data {
>  	struct dwc3 *dwc;
>  	struct resource *res;
>  	bool ignore_clocks_and_resets;
>  	bool skip_core_init_mode;
> -	struct dwc3_properties properties;
> +	void (*fixup_properties)(struct dwc3 *dwc,
> +				 struct dwc3_properties *props);
>  };
> =20
>  /**
>=20
> base-commit: 07c25043b233834ee0c407f41875161f4fea1bb6
> --=20
> 2.53.0

--kuj43dx263qdcbt4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdZqwACgkQ2O7X88g7
+pqXvw/+JC6ikWG9SfATs81f5Vs9VCwg3NVt2CMHfS6Cb2/Cyrdqn2wxBaBO3v2P
gCh3edYpsgincMW9pdi0rIPN1PjruAXosObCrQUmwnL+ruX3D1sdYxPjFJEBzHeE
4x2sy35Z9t+SECsypZXvYNd+CIdQzqCrT1OgEoFYUCa5kgNTpXONwQZGeGBq8u1v
92X3KRcvcgWfGHSjKzqPblmHFDh/MXLSop66lYeS4DchuZl+jfQ05wZVtixkhonn
uzcT12gnWyrcpas0ya+ZtPMq5BtBAwPo2gPSVXgHC5dbTkM8Qf42zBCdsYqFPw4D
nLoVvRU/BS1tlDIaPKK3kd6Hg2ghmf2GNcfkZpwPFJyzJ/rk0+8KRhxhCBOdf6+Y
viIpj3g7kQTEB1tYaled1u5PIX7MSfyqTQV8grxLpE1E6wBgnAn1GG6SJuMPL8NH
w+NyMjMwo2seq2Cdu7I+3/JCquSRtONF6bcgaDHzUAHpiRFkvFeDn807efgKk7Dn
tXQiAvA/fO51N9th6sK3klJreHob2Ew7ovl46w8adMdb6X1y+XxJ3rRFzquhgG0m
WhBfeybTzBHs/h/8tvF6ru36Qh4uZm0FzmJkRr/S2MyYeQOPTwYTtrRP/xCqIo+Q
ZTJwR1l1BQNwMrXUOmH3ZjSaSfIe8QGcMFkrVhoSvdC9cqCa2Gs=
=5vJj
-----END PGP SIGNATURE-----

--kuj43dx263qdcbt4--
