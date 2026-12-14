Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257480;
	b=oF0Afk7AKARZ9nMt/MCg6mP6g4r7a06QUx+PyUnMtyn0zN+81BM90MaUCNjSQkTsRJ2k
	 5Qk2CydW96XiVnWdis9CIFADzjUPaSDD6n98smFBFM53ajtS62K6Fsaf/6pY9nicdTHjY
	 BwYMtkqzyTNcYnXnxJv5jUNwkKDbIVv5UdmhusRJeAJs75Sodba9PPhj1L0pvQ5NzXvR7
	 SMfC5NKXC4AYMeeyxh8SAugEjdT9/6T2oNUvv0v1MGRk5MfNkV0pMKDqar3kVZ8Ta9MS0
	 KED4BKFtR5Ma6kXwT5x50Ust0fQWe4CmkU0r7nHNA7XdFvw9gVSjJlAidsOpMz1FGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vkXheD+MLabEOyuxW/kZjRY77s/c4shKHDBXG1UN0CQ=;
	b=VXqnorFMkpyglXIgOt4xFuIAi9JZC0241zonMlpRLrdSq0sIFlLCAgdHRWDbFylCiUVI
	 sSK8klQtoRXz2TJup06dM73XkT0qIGmx4W3MNQKoytd2tPeC1TKG6Wzj/5h8OLMM7QXWb
	 0dCZbE7WO3tNvnuHET3F94Rw0pag1vxSvrR0VOEtZ6AZnF6VgM8b+Wz5DWgAwj+5mMjEc
	 oiSMoySqBm9rmSLZrdMgGRM4Ko3z+wpnvx5yQ9r0lpWdW02OqVInUeqMXezmtd0nAg39d
	 HiWA9MwFkM9lmdntYggt69RBnjDxhcgCA3hpAN28K3P0Hl50pu2D6JVa85DJxQ3sytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsAT9O2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20961606A327;
	Mon, 14 Dec 2026 14:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsAT9O2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52BA1F01564;
	Mon, 14 Dec 2026 14:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257479;
	bh=vkXheD+MLabEOyuxW/kZjRY77s/c4shKHDBXG1UN0CQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rsAT9O2YIdrTkmj8b4C0eC0lI6k9E+t0eZTDXLrkhSVAfaNOXp8Ya6RglIBWamm25
	 85T0xtJCEBo3S5fKK5HPSmDfQpBVAuTRXj8iP9WzKgiLbYlBG18k4iDnbx2S0iW1ye
	 EOXuzADtawPzL5lqR/B23ZKlxgs0Fs4CP7K8JbKk=
Date: Mon, 14 Dec 2026 15:04:32 +0100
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
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <2026121416-glazing-reprint-87d0@gregkh>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>

On Sat, Dec 12, 2026 at 02:10:36AM +0000, Thinh Nguyen wrote:
> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit and gsbuscfg0_reqinfo.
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
> ---
>  Changes in v3:
>  - Rebase on Greg's usb-testing branch, which has patches 1-2 of v2
>  - Remove DWC3_DEFAULT_PROPERTIES from the new dwc3-rockchip glue
>  - Link to v2: https://lore.kernel.org/linux-usb/cover.1796406074.git.Thinh.Nguyen@synopsys.com/

I get the following build error with this applied:

  CC [M]  drivers/usb/dwc3/dwc3-generic-plat.o
drivers/usb/dwc3/dwc3-generic-plat.c:280:10: error: ‘const struct dwc3_generic_config’ has no member named ‘properties’; did you mean ‘fixup_properties’?
  280 |         .properties = DWC3_DEFAULT_PROPERTIES,
      |          ^~~~~~~~~~
      |          fixup_properties
drivers/usb/dwc3/dwc3-generic-plat.c:280:23: error: ‘DWC3_DEFAULT_PROPERTIES’ undeclared here (not in a function)
  280 |         .properties = DWC3_DEFAULT_PROPERTIES,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~


