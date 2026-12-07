Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632696;
	b=KyJr+YpSUfsJRRpW21PIZyjIhyIJ4v/Oi02bESri8cims2Qtop3enztS4jl4XTPrxaPl
	 Li4cnjMeXqmefjDQ99lULYEhEU1FuSz9QDmU8e2vYaMlQC19VneiIUlk4XywRb9vjdhnr
	 CphwPYTdCi42f/QbT487NAu2f7ghP/jbt69+9XTWBuiUuHZwjS9D1agZCbVkxB7w5N+ct
	 JBdyZRcuJ0CW5yx0MW4oZ4UCdofSq5TvZWuD1GV+aa84ioqwQJwAepxFr9qM5OHPupKka
	 /aOTqDoS2BGvxQeWf5C46k3/c3m1zuAgxUr/Zad/6a4/MtJrUsHgrLjh/1Lb4CKiTJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632696;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
	b=kAaPcDVGgtbS+Ot0o27K6ST+m9K7AntFWyoUNxpWj/w8659XnPtblyszXAMhYDT3cJDS
	 7KmoWcXxNCY7U8rLQCWqblzQ33JINj6+EXEdXJe76omTuSOVKWdId6l7G/GiBo+qCCsqC
	 nHbWx2Ya8AHCWjs3hu8AObwz+xbxblSnM0pdCXaY+LZ+3ScOo0CDyC9EKIcgguo/egwsJ
	 8JDJzosKvADW4ZqBsrCEcbbg2xN2ggc9/kI+dtc99Kb36vG5SwJc8biwQfSRo9TR/+oaQ
	 LflgKmpdXsQoBXg6q+VWe+iF4tphH5s4fxNG392LNb2tqsPBRVpl2gn9cl79wrPbN7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="LGCXu+f/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.25
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011025.outbound.protection.outlook.com [52.101.70.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02731606A69E;
	Mon,  7 Dec 2026 08:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02731606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=LGCXu+f/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rrgfS5Bm+P+7f8SKTeEw1WpFNJlWqbLAffMFJEYViNRmR1RCNw+/yNccvFYLCSQam+QJcTasrQoifpaWk0GpCB+pZDrlX5ZSDCR+6sr+5d02eGsGjx54V30VaYrAI+oHkGjGJLEx8wTOyqjbIE2x/z+C1SIdUSv/nSiEKGf+/aP4wVbekZ8Xya4wYjp3mcGgjTVJnCe3ItmLF/bfOTm8I8mdO2SaZVad/P42s96wqYcM1Zl6T0xsBny0gnYPhJB8iLXAfVAYrasXpOKYXnkFLhnw3V4ageOSqQPfLto2IaKN0A3WCgxAZKh2/e7a+qCnzG8zGwIgfNExsZAICGficQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
 b=u/+hhNL3XVzeEYSQ7QUQ5siyj00Wn6L1nyDQ7SOtVlI/DNLeizx5QHQr3hg+xv0fk+Rq/dVgQft4Kslv5AbIDo+OfgomQfnOEJ2ONweUAjwiA+EBHgfHxUf/b0vh1VQ+kEnoeq7B24M54o4ZpXpWJIw86w19c8kwrAZPhzLP5n5BpLarqsr5/O8LM9nNSER6PgQO7lBlJcHiflHj+cpMhHXSVP6Z+NTZ+xBY2iVIE4uiqXq1uH3Cx6m67NOfeujYWn+tzVzHMzFy39kDBeL2ZBBl3/H0OtJhHqw7n+7U6Q4DeTz8TfnebSnvOmQ8z+ec164C7tdL1hvC4bWdUCU/Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NEQO4p8yJUD4CB+lFLIGXRKOGqMaz8axHVg6Oj1WM84=;
 b=LGCXu+f/p+Pwha9c2FzWQoVf322J/hNMsQPKy/YysdrabZBF/InUpfH9FRX5ds4KdXn3XWQHSafDVSJOQXKWIKYaYVyCMX7NOn9WcKFVd6ogNoTMe8nGhdNXP5C8lWstrAZ9c2U6ctlG30kPEVkXb4duqbqC28C0adgzaoiJAF8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by VI1PR02MB6095.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:13 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:13 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:24 +0100
Subject: [PATCH 11/22] ARM: dts: samsung: exynos3250-rinato: sort all nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-11-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5833; i=henrik@grimler.se;
 h=from:subject:message-id; bh=qJAYdTaYwF7p8qNYyscQogRsQZOpfk9Yk3t8Qi1QRiQ=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAx7ZMDJM1NrNJVFoP2pvBqODmocX5/jDqsg
 TrHDQvbMFCJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwMQAKCRCwB25JC3Fh
 a07sB/9jbblco/mMC6VSxQSsq8XOlCshOVIsMFvkSInhQ7lw5NFn2Xj0C3xBGf1+lmka4uuLnA9
 VCGTx4w56lSZdizhEJR5xCN13MCxtJpJmcsZhSPwlljyUwTfEmjQ+7iIoG3ILcdEhqKV+w58oe/
 80IR0lAFTQxPG1vcqpglzBvwAOT56+PM5YB31bktq6iEKo8x5/As3fgCD/fatt+XcOFdKViqxGn
 ElOsU8JUubgkjKPyD+OGzRxYpk1583db9S5cPcpH7yIPl5doCwLNHIro9PG4ErBw+YC/VAsjNiS
 6ZWZbpO9OeYiGO3hyYvb/Kq+Ukh9/a94/zweq/HoEx51DY+Y
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF0009E2C5.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::448) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|VI1PR02MB6095:EE_
X-MS-PublicTrafficType: Email
client-request-id: 82c3525b-4b90-48cb-a337-00b237dcd5f5
request-id: cf7886a6-6a1e-4a88-046b-08df543d6e37
X-MS-Office365-Filtering-Correlation-Id: cf7886a6-6a1e-4a88-046b-08df543d6e37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|18002099003|22082099003|56012099006|10067099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Ti4fcttyNE0N2OzTvppgV+xMICDxVtRql7V47tx5v/D9ob35PCqTV4/nJ4a1hW/5Gq1CfVYWXLdGPQA/TXlnS9o9aR1+zETXya8kaWc/nyxt/VgRe08JUeJpDcJh1dj7/bf1d04tTUF3IrJwfyPU0oI43cEYmw0GeJ0sa808aV7+6rRlroFlDjj4rjAFma+T0bEvhKLCDdD5r4q4z5L545GdeRoOiQzrLhvDWMuRYqFHcEGhDvF8RdKxU/3pV6CYxzy0vgXgRsfyeHrLKopbMpWcIzpSmHGl2c+52Oc3wFc5kJj36LDVVWBu0IfKVt7pzTbwhMMJaPA7fykyCcaUZuL8XvJhUXTHOBmx7nwwc7tRCCRhUdBPhS/uV+bi5BCQxGEFrqC9j9/gBBxDUHyHNTVjSLvns/mzucrGh8lOnfwnRWphbkQDaX0hCDcyxG8Y3jVWzh+qaYbyR6Fokw9grqKx7r5fexlrj0QBxM8gbkcyAuTADdpmIvlsJmlqEn+xHE/PzG4K8zrHv4PsD7+sST3iyuewlJW2QJoBXkEpztHV+fRCRc+Cs2TURTT+/HumarJD+ksYwPq+yThjOtGJYVcNU9zEkRG5QuCdNTCp9wN7ZMPIon7o+jSLRxxbTcB2uHRogBZa4ZJET5VSYy0DZiHKJA76CmYCsBiqlGgqu7g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkNRdXZFMitWWEVUL2J2OW94bWxzK1dZVGxkYlYyeTN5YXh0ekt4ekl3dXdB?=
 =?utf-8?B?Tzl5KzZPek1VS3NHWTdHL3NjWDV2VnVJSWYrNlpVYkhQRzlreUkrYkkwY1JO?=
 =?utf-8?B?ZE1UTU1WMnpENytHZDQya3ZueSszNlJsTVhqVFFBS2NPTFBZT2JxK2Y4M3pj?=
 =?utf-8?B?RlhQNmpDTTZxT1M5ZmdTd0l1S1o3QzRKNXpuNnROeDZ6SitKT2psbEZwRmp3?=
 =?utf-8?B?ZllYRjNsbzFyWFQ4Q296S1dzUTVSZmlPU2MreDNUTGpjYUQzR2xuM3ZYemJH?=
 =?utf-8?B?YWxqTmwvQlcxVVJrT0J4TDN0YnVJaFkyZjkwdHU3RXRRYWQyN2hIYjNaYVRy?=
 =?utf-8?B?YmQzWnZJTVpJOUxJU2VJdG82RkI2YnVkTGVpZHV6a0lQbWpJTWdIR0pZMjlF?=
 =?utf-8?B?RGdDR25KVzN0emM4VnVQdUdJT2hqblRic3FFZVd2ZlZCSXFkN1REYW1nMjJ5?=
 =?utf-8?B?d0N4cHJSRmQrTGdKQlJJL1J5Z01JSUp0eWZmWW0zYlpuTzZhWUNPSVc3YXBp?=
 =?utf-8?B?MXhkMmRoOGxSYWtLTXprRkNBZk9HZ3B6UDJaa0JMb2tsNlUzdVhQSFM5TFZU?=
 =?utf-8?B?Ny9QQWFKM1h1bkk5Y0MrblRqR0xLdW9HR1lMZzFQYUlVYkZtR2VPbjZFdzQ0?=
 =?utf-8?B?TGlqbG93S2pZblZjR1R2eDRmdDNYVTJXWnZHdXhxZU1PN2srblR5MUppUXVx?=
 =?utf-8?B?OE9YU2NDSzc2OVhSQVBjMnJlcUNKaVlxZlZQZzJBK3FvOG1SSDZKcFVQWXl4?=
 =?utf-8?B?dG53K3F5N2lXaThSUENvQ2dzS2NHWUpnM3A5TFVjZmNGMWlWQk5VaE9rdzU0?=
 =?utf-8?B?c2Zhc1g0Z1MyNHdDdjcweXJBaVJNcldQUTFhbm9RQzdtd09maGZLbytXRkZa?=
 =?utf-8?B?YTAwRFZIdDk1VHFoT1NQMW9aNjZ6K0hxbjdQTDI4eDMzeDJnZUxmZ0l3ekc4?=
 =?utf-8?B?STh1L0I3ZjgzVjZtcXJ3aUxoeUE5TWpyVXczTUFrNnVxV01wS0VpcWRJTVFY?=
 =?utf-8?B?bmRhUW9iVmE2aFFoTkJ4SFhvT2NDcVp2aWlTa1pXSll3cnJVWnFtVmV3Zm9k?=
 =?utf-8?B?WXFBeXdZbDgvOS9LL09Yc1JxbExNN1A1R3dwYTlmT05wZVZ0ajljbEluVkY5?=
 =?utf-8?B?dU93ckdwS1J1TTVUb0QzWTdSM0RFTnNSVEY4dUNnN1lNSGwzdWZKV2VPenB4?=
 =?utf-8?B?Ri8zYjBzWjlGNllmNUZzeXBsc083TDN5MitCQlBtRGE5M1RON0J5eDlIbGJC?=
 =?utf-8?B?ZmNRbVRMS1FZRncwRW1WQlV0MERhNXpMcWhhUTIwSC9zWkVlV1VuSU9KZHRh?=
 =?utf-8?B?TlkxYXRBbjRYM3ZSMGEvT2toVmtkd3NVSXU2eUQwdDZ0dXgwbVl3NjYvcWo3?=
 =?utf-8?B?ZENjMW5hV0FGZzdVN2dSdUxiWVBab2dvN2FhVEFYaG53SW5nNTZkRGFwSE1R?=
 =?utf-8?B?VkxoRzBraXkyUHJPTGZHa2ZQVm13L01VQnFzaUVPSTAxb2Q4dVE0Mk0zOXU0?=
 =?utf-8?B?bDcrTTFLRmtmNk5UeHlHTWhINHVwU0xNQytUUWU0Y3NxdVBaSG13L2hrK2NU?=
 =?utf-8?B?VjZ5ZGVSUTh5dFhsb2Y2eFljRFNqK0xGUlZMa1FqVmhKSlBtc3NoVmo4MUdi?=
 =?utf-8?B?K0czdGo2Y3dORnlwQ3MvTk83WUI1bTloYXJRY2pINitOa2FJZkQ3Wk5HVFBq?=
 =?utf-8?B?dDdROW1randLQU5XZXhxenlNNHVaNVFLTWl4OEtQbHJ3RnFodnBsNG1PLzlF?=
 =?utf-8?B?U1YxbEdmVTVQS0VmRlVkWnNWU3hqMk03Vk5tZk1rY1hXUytvSFBNMjJkTmt2?=
 =?utf-8?B?SENEZ3BuYmhQV0E1ckRDcGtYZFZ4SHYzUnJOUnNOREcwS0dRQnZMMWhuT0Ji?=
 =?utf-8?B?bzJ6RWQxd2wxTFliOGdZR1RvVlRqZWJZbEdUcURJTmVDQmd2aGZxcFBGeStV?=
 =?utf-8?B?SkZxQ2NmTURHOHJXNWl6Y3ZZODh1Q2U2L0MxcTcrQksvTm42amZKZUN5M1dV?=
 =?utf-8?B?MjU1RS9paURQaGNzZ1FiUVZNVUNISTZvRTAyTTkwbUlXM05BSzBKOWNFcTdp?=
 =?utf-8?B?Mm9hMW5oSmhyaW1hZTJ2d2hOQ29uOXRrVVJsOWx6THZYYi9yUzQ4QjZjUTRB?=
 =?utf-8?B?ZzZTbmNYRndhbm9TOU8zUHZZeDhvbDl2S3laOUJPR2V6M3dOb29kZzlxeUxX?=
 =?utf-8?B?NjZab0l5bnVBN1J4WHYrMlFUbVVtN3ROUVRiRXF4Y01LWTVqQTluRnlvRjRi?=
 =?utf-8?B?bVFKY3VodjVKVTUxOXpqUWdLODJZUXI0OVNVK25weW1DUXMzaDhlamxadk15?=
 =?utf-8?B?bHdwZjdqN1BBWTVjR2pQbDg3LytzNHF4ck92Tm5mRy9iTkYxeFRWZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf7886a6-6a1e-4a88-046b-08df543d6e37
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:13.0911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jnuxcTvaAYetqz7YENxpPu+iGKAdRGSd7mfQWqWonxmX5OpYoGkCVoQFAmJ7/pNKh/AlYEplmyMhtBtF/7q/iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR02MB6095

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around rinato's nodes to achieve it.
Fixes warnings from dt-check-style in strict mode like:

  samsung/exynos3250-rinato.dts:83: [child-name-order] child node 'CHARGER' out of name order
  samsung/exynos3250-rinato.dts:103: [child-name-order] child node 'charger' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 160 ++++++++++++------------
 1 file changed, 80 insertions(+), 80 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index 8b28857aa182..bc5926bd9be7 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -31,11 +31,6 @@ chosen {
 		stdout-path = &serial_1;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1ff00000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
@@ -53,9 +48,11 @@ power-key {
 		};
 	};
 
-	wlan_pwrseq: mshc1-pwrseq {
-		compatible = "mmc-pwrseq-simple";
-		reset-gpios = <&gpe0 4 GPIO_ACTIVE_LOW>;
+	haptics {
+		compatible = "regulator-haptic";
+		haptic-supply = <&motor_reg>;
+		min-microvolt = <1100000>;
+		max-microvolt = <2700000>;
 	};
 
 	i2c_max77836: i2c-8 {
@@ -72,6 +69,15 @@ max77836: pmic@25 {
 			interrupts = <5 IRQ_TYPE_NONE>;
 			wakeup-source;
 
+			charger {
+				compatible = "maxim,max77836-charger";
+
+				maxim,constant-uvolt = <4350000>;
+				maxim,fast-charge-uamp = <225000>;
+				maxim,eoc-uamp = <7500>;
+				maxim,ovp-uvolt = <6500000>;
+			};
+
 			extcon {
 				compatible = "maxim,max77836-muic";
 			};
@@ -79,10 +85,6 @@ extcon {
 			regulators {
 				compatible = "maxim,max77836-regulator";
 
-				safeout_reg: SAFEOUT {
-					regulator-name = "SAFEOUT";
-				};
-
 				charger_reg: CHARGER {
 					regulator-name = "CHARGER";
 					regulator-min-microamp = <45000>;
@@ -101,24 +103,22 @@ LDO2 {
 					regulator-min-microvolt = <800000>;
 					regulator-max-microvolt = <3950000>;
 				};
-			};
-
-			charger {
-				compatible = "maxim,max77836-charger";
 
-				maxim,constant-uvolt = <4350000>;
-				maxim,fast-charge-uamp = <225000>;
-				maxim,eoc-uamp = <7500>;
-				maxim,ovp-uvolt = <6500000>;
+				safeout_reg: SAFEOUT {
+					regulator-name = "SAFEOUT";
+				};
 			};
 		};
 	};
 
-	haptics {
-		compatible = "regulator-haptic";
-		haptic-supply = <&motor_reg>;
-		min-microvolt = <1100000>;
-		max-microvolt = <2700000>;
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x40000000 0x1ff00000>;
+	};
+
+	wlan_pwrseq: mshc1-pwrseq {
+		compatible = "mmc-pwrseq-simple";
+		reset-gpios = <&gpe0 4 GPIO_ACTIVE_LOW>;
 	};
 
 	thermal-zones {
@@ -300,6 +300,61 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				regulator-name = "VAP_MIF_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <900000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck2_reg: BUCK2 {
+				regulator-name = "VAP_ARM_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1150000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck3_reg: BUCK3 {
+				regulator-name = "VAP_INT3D_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VCC_SUB_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VCC_SUB_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
 			ldo1_reg: LDO1 {
 				regulator-name = "VAP_ALIVE_1.0V";
 				regulator-min-microvolt = <1000000>;
@@ -549,61 +604,6 @@ regulator-state-mem {
 					regulator-off-in-suspend;
 				};
 			};
-
-			buck1_reg: BUCK1 {
-				regulator-name = "VAP_MIF_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <900000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck2_reg: BUCK2 {
-				regulator-name = "VAP_ARM_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1150000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck3_reg: BUCK3 {
-				regulator-name = "VAP_INT3D_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-off-in-suspend;
-				};
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VCC_SUB_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-on-in-suspend;
-				};
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VCC_SUB_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-
-				regulator-state-mem {
-					regulator-on-in-suspend;
-				};
-			};
 		};
 	};
 };

-- 
2.43.0

