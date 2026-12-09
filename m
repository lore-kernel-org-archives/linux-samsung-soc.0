Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801689;
	b=MJ6owGWQbVwz0F618RXd3xYIWTmH1gILHHBPzD2XDuT1sbGL8M9K3Y60df37PLGB13xV
	 iDjFF2aysXiiDkmzLPWodQmwAEneR8h6NcLMUHmOLpfRNJMbPOt87adxhRP2dBdT8MLCz
	 oCvnAoy+InCpAYwyccDETha6aV9HxsK3rpAqlFye72dToXTDM5brVVyVAmN2rvxCuLZZ6
	 T4U5qGg2MkxVZzvCVze4cpqsLfXfXSQLiLXbcDd7AW0c140YzsGyw/hLvMN6ZHLqaXVo+
	 W4lsmQDWcMIDUDeZsAHa4cX4zVEw7QsaKkdksun2aUswB0CAGxGQjL3vd6c09iPQPKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801689;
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
	bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
	b=dmS0K05Vek416gViAAo1ZrVF8P9+pq4xcU7UvPpkCydnsXnfkjytV1EG8HEO70REfPWN
	 vakckEl8f2c7/wa2S3YhkIe99wPsN+lFtNJifaYnQK1MVKf6bt4tu/7eQNfWOqGZ1YJtV
	 14pHdP8GlKAgzpRPDubYOAHG25HwjZMp5by6PplutF9NjWuDZJFqjSy8TzV06nDyhP8Sq
	 J7jbwU6sMlwgri0cZ+7EqmaanW1UzXcSYUJaeHmM8GnVxeDVx27yzxrz+LWjuVCfgO3xD
	 AVUGkVFfzefxkiShFgQS3rt3Gj1tHAxvCRrmWdbGFH4g2x+wPnwynfzhCOaCgOUEJEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=U9wc89FF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61DC60A262B;
	Wed,  9 Dec 2026 07:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61DC60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=U9wc89FF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHBP7Ybey+E0zIVcDdVgqm9gTKpT69HvGizYMfMU8b+3E0h6agPVNIyXnzzToEzQzaqZZVzcDy/RQgW+QF81slf6dVLg8lgD3nUNYoDOdWlgRDJxDm07Qs6q9g6ktAXVJVDP6O6VG8Vez2X+UKJch2Degsbo8lRtZOcT91aQY30oh/oOTOrIysflwuX/6KRotQ5N6Gniy0w5MAMSwHtzqLG9vBeAy8m+i9J3BBkP92op+TiG6KHslnMirsjpjIZ891cwITpeCWear0gq8bNsv2uZqRZ4ORBpOTYtyRZGh1GMR9nIb7gI02I+zQxm7VyGcwsZsM1h9oqNTMw5nc2pwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=Q3Cwt/+kR7Kh5q6xjw7sKYTk7+JfzZRdgaFYUBHWy5yZQN5xKZIjC1e3JV4N5Rp0CgUgPgQZvI9zsdckBqPmzv5j8IphDujOKiNITanl0gYBX5K7MWxdcLpRACuF3J/Sg0ZjOWL3cCxbJsQbIefmr7yICcVOg7JCXRDzlgypnKa5+gQZn0g72xrO9KC8SLllHPbvV0qeqfb3XtFSECNf2djLvVcZwiYNPjpttMHilb9APgp1A9xc2UDYcXRc9ls/t23ve6DU0t2ha0g12l2L5SDMdu+qwSEHhjw239ICXwgF2ehX4yZLk0tCrxCJ6DA35oB1o/UuN5IIjKs7hEjz1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=U9wc89FFBkdhTQwvFzfbv/tHS4ulKWmOuID8f7Z6cmSXYIvppMQfO/gwqTYLiIREjYrQODBTNkdfVPJ6xxB+2HshEBKRKkCWzVtQqn8MIYwvrp/vJhKVH94cmBA2NsaZ6TOVXWbyzwkTm12CXgfIaiSjpvOehoGcm+MYELU7zSA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PAWPR02MB9685.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:41 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:41 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:20 +0100
Subject: [PATCH v2 17/22] ARM: dts: samsung: exynos3250-artik5-eval: add
 blank line before status
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-17-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1345; i=henrik@grimler.se;
 h=from:subject:message-id; bh=SF60d53jeI/NhctT8atnbYXE5iuYArD3aaogbl57uCs=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRt0K01l9NOP0OPbtT3BwOkwzvpLqP8Pdnmr
 /8A8t2FBhmJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEbQAKCRCwB25JC3Fh
 ayWHB/sGI4XErT46nL3VtHiaeU2aMn88hzLl2zzaKalbkDqjiLlJs5GcuP5RJkkkl/dFqyadO/n
 91GgryvLEw0/K3haRSXgNqka3R5e/hv2X5LzNTkwC3QiAj7crC/GNTdixVdG+fCzvXViosHh55A
 92aKc1OuwZeTcg4gpnvpyZt30gxic7Pe0JGn0jo/0fObdJXHAXxPJab3r5DrfoBHpvEwNEAgC/J
 WW9Gph2Iv1zrC6M/+UTOLenHlFmB1g8v2dHmWYSQCH2Bk4W0hKCyyskPyvZjHFB1PTsbECSMDRg
 Jp7ZJ4f5bEQdw+cK4oUL2fMTKiOlLlE8eK12yxXoDBxbX7pT
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0040.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::11) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PAWPR02MB9685:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2126a581-66b1-4cff-a12c-c9c2c1a122f3
request-id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Office365-Filtering-Correlation-Id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	fVBNzUsHzk7vk+9HZjR2ZL9Fbqlp2Rmw7NKKdDj0ow3Lp6aC4TIxHaovFpvBdtDCvEKBx2FTfCqNizSsNDQ3AjhtzChgtlqk8/TOVFU9N384iD5Pq5vT0+wyoFQyZhCGcxKo0IJlzSXL384MoPLcQW17jOuvj2au6LjY1dzfp9SNgjgHuvcXjGEluQSYVEL59iEJPJtdoY4hor4VmM/6AJ0b8XLNRBmT0gGPzrwnGNlKPRwCdVwYkOM84+kWbucvNjn+WuVmLq0GZX892VsP/iRS2tH7EVqIbZ8OMd/EWxsH0pd2Yd/VNbkQYjUne6fewHiw6Nop0NPPM4yjn1Oa7ob5Z5VT3t3pGLT7Rl7PGuLcQEPVCgO5Dlth+JVHvtDLBkJoJgoqUIVdhUcx/pi/4y5LEeenSV47k/Aj+pB2qjWZcaXjcPM1KLygKxYWdNIbeVzlfH2l+TfQcLQSRkJV82XHOGRwzk5V8f8MWJsWTp9JuXKnrBn09o5xYsOoMyJYTzLt7Il4I1C2Xloj0SvDUXIxKTzAZGAyz+u4spE7ZrUW1eo6HEa//sQeNeWLS4Bnb7hP8zxJvYD2BzOY+DNZy7ibgMD36mTl4GbtFLKnR10b7NIpRLJGqAx/AFNYE2dwS48ZymmcqIN5VjxzE6NVopPgeTP/8BOij2waEM21eI8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFNVZDVFek5jeW5NZlhSWlg3amc5ZnRCVkRRTnlJYWFVOGZDRlJWTjE1Wm1K?=
 =?utf-8?B?MU5BNGZQQlNISmVoditRVmp6UHRMeHhJZ0VLTlAxWk9aYldPMkVLeUx6bi9O?=
 =?utf-8?B?RWdlMUJUeDBoYTZVYU1HamdRY1Z1UklJeE9SYjFPbTZKQUprVGxMdzU3OElk?=
 =?utf-8?B?UFgyalc5dy94RllBVGhvVGZPKzdOdUhzRkRxY24vWHVBTlRMQTI3bWZ6WGM0?=
 =?utf-8?B?SkczYTEyL3k3V2NSYk5ZYU91Yy9pN1JMeVZXdU9iSXdTenpKdW55TDF0QTh4?=
 =?utf-8?B?bmlLNVg0clhpcWRzaFJGckNyS0xPN01BVUNEa0d3QnZHdjNVY1ZQYXlDU1Ux?=
 =?utf-8?B?eUdoczQvYzhIR1lWRmNiNkllSWFWS0ZpZzE3UFVHSk1ic0NJTzR4aEpJWUVx?=
 =?utf-8?B?RTZzZWI1a21WZ1RhSUptaTg4SlJTaWI2R3E5eG12QkFZenJKcitnSzMwemc4?=
 =?utf-8?B?ZVRHTEFEU1dUYkY4YzBVUWdQSXhGY1RMWnRkU243UGcxNFdZWUp0RHBlQkMr?=
 =?utf-8?B?Q0p0K29TeHNDOStnSUFlbFpCeHRrUmRzYVB4TGt6SlpaWDhnT20rWHZqVE5D?=
 =?utf-8?B?SjZ5a3hDMmtkYklPRW85bHFJRXNtczY5V2tYSmR3QkdPblhzMkE4dXNEVVE0?=
 =?utf-8?B?ZWVVNnlER1l1M3prbnFoQUorVTk0UE9nUGFQQVoxTVJoTlJORzRGSEIvWktx?=
 =?utf-8?B?dnJnd0NPNVJsdzVuSmFjam9ORDBIZzFvaTZRckpKZS9BRnpQeEc3RE9pQkt3?=
 =?utf-8?B?RTVPVEY2ekNLc2hwWDVTZzdaL3A4bG4rQWZaQk1ESVZSRFhxVWRYOW5Za3RU?=
 =?utf-8?B?elZWNGFVNGx0U3lDRXY2T1hGaHUvOENjaEpJK0E5QmxPNmdyVnpYUWs2d0pl?=
 =?utf-8?B?M1R0SnBkcXR0V2t0NmhtM0hUYzUzMEExVzBWVTM5VElRLy9BZkFYclhlRlh4?=
 =?utf-8?B?aklWbjJwb1FwUmpxRmFwdjMyQmd6aDVxTnJZR0QvNVhNd3I5SlVQZXJxVzFE?=
 =?utf-8?B?a3ZtSFFmSFRwa2lnVjZLUW41eVVBWlNGWDVvMkRzVmFTQWI3YVJvQjFsamlC?=
 =?utf-8?B?ejVzUFNWOTdoYkkrNHg1eUtXVGdWMkZVMmdVb29zYnJGb0ZKTjk1dC9seU81?=
 =?utf-8?B?eXdjbU9zK3Y1SGxabkJkalBGSW10UkpVUUxQV2lKeVZjVStsZCs1ckNLb2Qw?=
 =?utf-8?B?VWNoSTNiWWNCR2J1Y0pGV1FYdVgzZGc1R09uL1VSKzc3MTNISExhVkFra0lT?=
 =?utf-8?B?c3JPZlRWeUdyTHlCQWJpZ1VPTFhUeDFERVA3Ym9YMmZna2Q2bEozZ3YrZzlu?=
 =?utf-8?B?d2tvNTZ4TzlUWWxDZXVTTDI1cnllQTNabU9raUIrUERiZ0ZtdFBhT1dRUEY4?=
 =?utf-8?B?K1pNTDRkaWIwVG16SVdyVWdVT1JFdjRhQks4VGZ4R01GM0t4VWFGNlVETlA3?=
 =?utf-8?B?YmpXN25qWWJISStnTjZWWUs2OGlTVUE2MnlRS2s5dGQ2ZEozcUNsdzA2Wmt6?=
 =?utf-8?B?ZzhuWTVMSTUyaFNJWFE4MG83RDllVTVKbitHNkgrcEIrbXM0ZWI0Rk5VRzg3?=
 =?utf-8?B?ZklOS0R5NnE1eG8xU3didUJZTHEyTTVsVXhYdnplSWdEMkxtTFplNnFQdCtq?=
 =?utf-8?B?Mm9CY2wwWm5lWmx4UlRQME82TEJzTThHRjJobHM1SVFuam5uTXphblNzRk1H?=
 =?utf-8?B?QXVlbTM3bVFCcTJtWTJOaFJTTUNDNUZRcFJNY1NsR1Z2M0pFTUZLRmh2ZEti?=
 =?utf-8?B?QU5ncVZLY2lnOSthdkk5dXdkU0RMOXNVQ0tYY2dENVZQSGlBWkl4SnRYdU5G?=
 =?utf-8?B?dmFGZnpPQ1RXRmxqb25EeXNWclk5dloxMFJLQzRaV25lZllHUVV6R0xtRWFj?=
 =?utf-8?B?ZXhBeGlKUHo4Z00vYXBlUTNZSVhiNzlkeHhzc2EvR1lVSnAwdkxqSnUzUEtN?=
 =?utf-8?B?R3Y2cENPeXQycFhORWxjclFRdzB0M0hSSXpOYzluZjFabUVVZFpsbVpUOG5N?=
 =?utf-8?B?Wms5czlPRStCSktvaHcrUGI1ZHVZYWpCcVRuV1ZiZGwvYnBTSjhndlBVQVhI?=
 =?utf-8?B?QlRDQmFPOEVzOVAvbVZodm8yVHljK3A2dzJvUWUzVDNHbGt0OWc0aXV6RDh0?=
 =?utf-8?B?dnJXdERQTVFlbnRyMUtjYzJkUUhVZ0RoK2tzNjBwcGRKYmpKYVRCWjRqOEJJ?=
 =?utf-8?B?Z1JkMzhuQlUwd05kcEZGU2NqdFA4RHRxbnVabkhaMk5qbWR0Q3FHUnNBeEdJ?=
 =?utf-8?B?R1dXMkJBS0cwMldNenNJREdiODQydS8wMmlFMXl3NFpWQXB4YkowSXJ6clQx?=
 =?utf-8?B?TXJDNWpUNzc0VHEyUjhVRmVMZnRiYmJ3N1BvWTdTcGJEclpLVitEZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:40.9723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Xxhph7XeRbgSGdg98wK+wPrR6lYuRyWfcknH5Cd1Hbdb9QTKS0it/+wRGb18jIJlg1Zz2j+FDhEy8RFTKagRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR02MB9685

The status property should be last and follow an empty line. Move and
and blank lines where applicable, to fix warnings from dt-check-style
in strict mode like:

  samsung/exynos3250-artik5-eval.dts:38: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 38a3ffd3d78a..76b9f50ca4cd 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -35,6 +35,7 @@ &mshc_2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
 	bus-width = <4>;
+
 	status = "okay";
 };
 
@@ -43,7 +44,6 @@ &serial_2 {
 };
 
 &spi_0 {
-	status = "okay";
 	cs-gpios = <&gpx3 4 GPIO_ACTIVE_LOW>, <0>;
 
 	assigned-clocks = <&cmu CLK_MOUT_SPI0>, <&cmu CLK_DIV_SPI0>,
@@ -53,6 +53,8 @@ &spi_0 {
 				 <&cmu CLK_DIV_SPI0>,     /* for: CLK_DIV_SPI0_PRE */
 				 <&cmu CLK_DIV_SPI0_PRE>; /* for: CLK_SCLK_SPI0 */
 
+	status = "okay";
+
 	ethernet@0 {
 		compatible = "asix,ax88796c";
 		reg = <0x0>;

-- 
2.43.0

