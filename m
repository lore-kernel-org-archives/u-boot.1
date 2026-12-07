Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B2B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jA8oM1Al;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=haY5wxbB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 187F5406E4;
	Mon,  7 Dec 2026 17:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZprZm1ramIV7; Mon,  7 Dec 2026 17:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 875D5406F6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663429;
	b=lFzs5mMbkUiEzzKsXBldmoXcMvb39Q3x2oh1+i9zQ+IULvKmls9BpLZ4GAT6fr2ENxwb
	 ZT3GJEDUE+/nfo29EHu5MLcxnyZi2bvYEPRod4MJ3kTNqDaTVLFbP+5FsPNjMuQQ0NJTW
	 KTwVBRtL5s0mBpY+rQoTDK8ktfNSSudU+d2miSBTUErJ7TGgDSpCrC8SWk2kUfFDhftn4
	 AG+on2a8J6XXGMMjGVDFOszQ9CyWwi6o7XRNv1IpiHxQzWz3gIge2IwDb0sNll8UjQwbn
	 0k/5AZ7cTeSRWSMGRBb+RSrvdMZcEGSTbPcljkUF6hisn2U6GheuaTb4NoeuLafp7mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5+lmLjCljxoPezNu4K+ViyDqbBUL8p6vV6ysWECCWpk=;
	b=O+mogdclR7L587czVBZKycpqA1qQDTTVRS5wi477zqPCB/OsaHOUELO1tEKZ+znBGjmH
	 OZHIbhbtB/rOeh2wldCQMmoRF5d+YuHsQFyDODz5Oiyoms3RXQOKw+oR/xQCZ/Vo6SyYQ
	 3I3Z4pR0RoFavNxzO+ZXofjkDgy1zvN9svMnnqM26bvc6fA+LygNfsanymPc9vfmiqgXJ
	 d123OB0NDdwhWsByIBYpUMWPtTR3vcbtWPa7zxrqhkveUDftCj+kEXWUCN+QYYXDkT9Ts
	 60V+Pt+c8+qT6Ec8zjrygLeiVxBKn3DfbURKMIvb8sMtNsl5HN1AukOs/nqB/RQDUSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=haY5wxbB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663429;
	bh=5+lmLjCljxoPezNu4K+ViyDqbBUL8p6vV6ysWECCWpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jA8oM1AlqFl4b2Odq6YC/kbgJnPajerhgyw+psSIMp/xNhtml4Ass68aNRu7nBTvb
	 f4zn9L6fmtVVFQpBMo65BELUlQ8YDb8g0EzxiL40o5/C5rrxHHG6eYIM16bscOXiS9
	 NTEnA2HnJBq53Lvym+lr443x/4LSXqXytlKZMpcftV+TTE1me2IDaIgkz7AFQFHZ6V
	 QyMBp9iPvTPRNki3aZGyXsgsHbq+fhVs5uE6KPktyIFDYtk6D8R1Py38iWTjKA4yLi
	 CN8ZCbUIystyLeR+8s0oK6wBzK42tWQOdVh0u2XPuLlkH8vY9DeY1Q1LalRewq9Gpb
	 7TxjF5fWtHHmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 875D5406F6;
	Mon,  7 Dec 2026 17:10:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A49136A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:05:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BE90406CD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 02xfz7_nbylu for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07EB34067A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d107::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d107::;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=macromorgan@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=haY5wxbB
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d107::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 07EB34067A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+lmLjCljxoPezNu4K+ViyDqbBUL8p6vV6ysWECCWpk=;
 b=haY5wxbB6emxYEyXVYgdUuqKLM8e1kbtLqak3qldCc20cvhkZmV9Jj8+cZ+PEtk+nfuoAYISnFke1sDbqvJQ6wsQ/E4a3IiZciscJ3lm2gzFcGr/uy+Fpr3ba0sQnQr4LBKQCZ8NroR6jk7PED/uMTtJl/yvQZIxLCOMpH4gSY1Ti03A8LG+wEAMYBL/CSPV0+vp61w5EQ4krFU7pEAdgmhWi15WrhzqN/IUWBUQuS5hGmRHfAS1PdQkyj6BbLq4ek5diYRenG4Wp4tFEUT6WOtP/RweMnPOAQaK33MFp+aCRQSH0QaUPk+DRfSTTqaxfrSW2QHrl0zq36QJBAbWjQ==
Received: from PH0PR19MB997338.namprd19.prod.outlook.com
 (2603:10b6:510:3b1::18) by LY0PR19MB403781.namprd19.prod.outlook.com
 (2603:10b6:404:20e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:05:39 +0000
Received: from PH0PR19MB997338.namprd19.prod.outlook.com
 ([fe80::fd22:ee23:3e25:3172]) by PH0PR19MB997338.namprd19.prod.outlook.com
 ([fe80::fd22:ee23:3e25:3172%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:05:39 +0000
Date: Mon, 7 Dec 2026 11:05:35 -0600
From: Chris Morgan <macromorgan@hotmail.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: Chris Morgan <macroalpha82@gmail.com>, u-boot@lists.u-boot-project.org,
 trini@konsulko.com, u-boot@0leil.net, peng.fan@nxp.com,
 jh80.chung@samsung.com, clamor95@gmail.com,
 zhangqing@rock-chips.com, kever.yang@rock-chips.com,
 power.xu@rock-chips.com
Subject: Re: [PATCH v2] power: pmic: rk8xx: Don't set RK817_POWER_EN_SAVE bits
Message-ID: <PH0PR19MB9973383917F9C2D742CCF5AD15A5572@PH0PR19MB997338.namprd19.prod.outlook.com>
References: <20261125223444.603529-1-macroalpha82@gmail.com>
 <axZ3xDgXsBYD4Wt4@nxa18884-linux-1.ap.freescale.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axZ3xDgXsBYD4Wt4@nxa18884-linux-1.ap.freescale.net>
X-ClientProxiedBy: DS7P221CA0041.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:8:25e::17) To PH0PR19MB997338.namprd19.prod.outlook.com
 (2603:10b6:510:3b1::18)
X-Microsoft-Original-Message-ID: <axbnX0rl59heQ4xe@wintermute.localhost.fail>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR19MB997338:EE_|LY0PR19MB403781:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fdb835f-8495-4984-b5f3-08df548451a3
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|22141099003|19110799012|8060799015|55001999006|15080799012|24021099003|5072599009|23021999003|6090799003|4140399003|25031999004|37011999003|25010399006|39105399006|12091999003|11031999003|10035399007|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?TxWTcJONr7SRYa2gIiH70YNQVfva2JSO8662rbfwLQ0GVl3m185r3tKdtzgS?=
 =?us-ascii?Q?q2wcDhu8ld99KTlQkW3FTjSYRdDa2sdurVFW5+OKGrEU7CpiIdX7xThTszx0?=
 =?us-ascii?Q?SH7h0oDIx71Va3Z/64FbT3TwMiyIj4vWriIi5G63UfjvwF5uKJ3nchDav2Ge?=
 =?us-ascii?Q?IBL3rZgVqAfw0Tk6xbjyJ1oNx05yDCybk+0Ko7rIukqY6Q9obaKwFhjqoEmC?=
 =?us-ascii?Q?4PjLJ3k64mtTS0EM9oIeMSYGkBWo7BmmNdvQTPazNwMygD53ncwm2bytVH3y?=
 =?us-ascii?Q?a1s8xs4tBIU/1UMz/7wm4qbEeqUZSLD//dPx7z4iw/Zbpqe044rnpEIFCggH?=
 =?us-ascii?Q?W0/WgaIjOs1ZfvSHkmr4ztzSdFDXvZq7xGo3Q+8Z5dn8RDpxmWpvtxoxRQmx?=
 =?us-ascii?Q?COiKAu9FsOdaoY/6ZtutpfoEsT0vXK7AoSGHWC5CJJ0uLXRfAW+tHuo/bvVn?=
 =?us-ascii?Q?VNcsO/Gxq9ZSCB0nbTdKR2fSplFBXAQ2LH22Msfz95sMGg5gVos3+8pizgKO?=
 =?us-ascii?Q?jb/Xm9fetFpCvd9+f0G4EPUro4v6B5drI6PdY4dJgEX6fYpVFNgdGdvqTmSs?=
 =?us-ascii?Q?vJHFvJGewzI/KVexq/O66V1p2dAKZ42RQN8blhoqBuh3199JXpoJ6rSHpCRr?=
 =?us-ascii?Q?0rG7gdioZ60we9sLyMLwj4FnT2lErN2D8g9R6ZjEym8M6DI9/UUvl1rcGfnY?=
 =?us-ascii?Q?7HXNI7kT22v0GiH0F/nnPoR1n5OzfOc8zoPqMDwmsfD2XZebcxGBXWtDIyzI?=
 =?us-ascii?Q?aqfZlvE0nBIrsBLqlJ4kHhnVwJ99VmpclJpy3Q1eZEqXp7pt3HzG1n8vD1z1?=
 =?us-ascii?Q?5PPrtZSZSUT3r1EBr03s6c3FP5u4uGac6nU6iHO1UYEjXgVIv7u5rOEP5RQD?=
 =?us-ascii?Q?5CvqwUwnHmHznhJA89eOkC1+OsFAOSBBS7KdddN1oyqZEVqVzLhq71i1aw12?=
 =?us-ascii?Q?cHphJZSSFi9SBcNg3Rb9IvU7iu2+eXQgU1QkkglAio1N4Ku65i6xx/DAJ8yb?=
 =?us-ascii?Q?1BmyY1uwHErg61msGySyrZUGhQEmpDTCeiVeiNefg2YveFCC+TJ9nscEPAlP?=
 =?us-ascii?Q?i20vbWnP+FEVnEijVZf30ALQi8+GvZtVBOw7NCVn+WV2N/Jn8urM3ubK0m9m?=
 =?us-ascii?Q?ddbqdoicCCXT1sgQKOLGjkoJCFfCHR0HRw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0Qui9wW+2YGRs5Mb8ynYvdRvZSRhtjMRKdeKRGN41qXIUXatPVrTsM/L7Akg?=
 =?us-ascii?Q?6Tu13nqZOGGE93sRCdGtnbuHKP0tYeQ+qjpsXY8PX2VA0ErEmiJ9xNfaNWer?=
 =?us-ascii?Q?h6QyBr9RZOdtCpwUEZS+7MH6nTixYv2cWxwfL7TY3JRST497OJeF1DllYjr+?=
 =?us-ascii?Q?Cg4R2iD34hXXNb+Sx6OtKSXOjw9SEMS9h+ildNwXpCwDooMXepPc0YI3iL71?=
 =?us-ascii?Q?hNqXl2bPFaK9pyPWwH86FFWtNOT/v/OxbGpp1AEWNNW3nw9tKWBbEHAsGvIj?=
 =?us-ascii?Q?stfDghFKeINjt3hADIlkhX9k1lEArlE655JVERK4V1gNLkx2ujCPDIKXSz+K?=
 =?us-ascii?Q?R5LwXc04tVVxWXPFBtaAE5+61zC/OtC+TKY/cj279Yt0QZyKmbNAo/8CxZh6?=
 =?us-ascii?Q?5HoQLuyS4l70DovxbQQI3/EXc8aPcJUxr6J49HYlEQMMUji2uFaawxe0INmK?=
 =?us-ascii?Q?Q9qhnTipSOYBFTF765nuJf9O0jCisoFSQi5miy9DRb90sdOxErbNEqnKIQJ9?=
 =?us-ascii?Q?5fJaNxjV4qXeZKyv4UR3mZWOTgOk658AAMKDL5azOaprTWoWgxHUwk8YLs5X?=
 =?us-ascii?Q?719DefqWwcpLqZNowEPkXgGEvw1yHkwVUZ6h9Np95VGdfDqzdAqxQ2rMem9E?=
 =?us-ascii?Q?YrG3+MYjTRuNf2OJMD38feTaN+HDCIdroT/JshbwUuM0v6XUiTWpPTx3URwA?=
 =?us-ascii?Q?+7CZEAy7csKriawzhSxhijG74mN9DVDNff9E38ghXbEN8y3aXeFwK5RI0z/F?=
 =?us-ascii?Q?Vj/hwJ3K1K6yP9wZlPVBfV2m0/c/OVtau3e0ons957VhjJBlhI7UdP1uMaIk?=
 =?us-ascii?Q?5Dzf8ocIE3DGDUNrTYR12JdvyC86qyTwm3wWoduX6JNcmZ6Ela0F4i/HIalE?=
 =?us-ascii?Q?xVWuAoWhsarIigcvUJIOhpxmlZoOUxUi8nLpl61yP2/7wO8dOYAZPk/5rwJ/?=
 =?us-ascii?Q?4AfYpbzdgDjvzhw4s0zysCFkd4d8SC8ekBxp0fWOZXpAD9ikRkuL8oS/xBfC?=
 =?us-ascii?Q?lJMbh0xlGrRCVMF8TdTtTVZd32DQaonlJVS9Pt40uosHECnVfq9rvdfbrcXQ?=
 =?us-ascii?Q?nC2aEVKs8N8I/92rwMQZxnqwSJycQ0yRtRAPhikbyLKWw412ANGEmA13FL0T?=
 =?us-ascii?Q?uLU2bXzUJrsuAB8DeljA2lV/NZAfRgTdNSg7QGDaVTZBMffJsiVvkZ3EqZeH?=
 =?us-ascii?Q?TqbpvxHTpbtZULADr2/C1uPXN2o4l+JLvLNM0c/TQUWqC0UuFvyb0u/KDT+/?=
 =?us-ascii?Q?yBvd6aIwgRmp1WV4/cTwa8e5k1UX+pMgR3k0Tx9E794Oys28N2/YPJpr/x+P?=
 =?us-ascii?Q?lRSHRksu+QQdmvzKaYG+SFlbgxnHdgmolaLO7Y752csnXtbjrfRbnKens1Cw?=
 =?us-ascii?Q?IHVeWZ2L3/rgizxQBp5wH/uWI9Yw?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fdb835f-8495-4984-b5f3-08df548451a3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR19MB997338.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:05:39.5474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR19MB403781
X-Mailman-Approved-At: Mon, 07 Dec 2026 17:10:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:09:24PM +0800, Peng Fan wrote:
> On Wed, Nov 25, 2026 at 04:34:44PM -0600, Chris Morgan wrote:
> >From: Chris Morgan <macromorgan@hotmail.com>
> >
> >Don't set the RK817_POWER_EN_SAVE0 or RK817_POWER_EN_SAVE1 bits, unless
> >the device-tree property of "not-save-power-en" is present and set to 0.
> >
> >Per a discussion on the mailing list these registers are used by the
> >BSP kernel to save the regulator state at early power-on so that
> >late shutdown can ensure the regulators stay at this state to prevent
> >a possible overvolt situation. However, these registers are not used by
> >mainline Linux and actively setting them in U-boot interferes with
> >their function for BSP kernels, causing systems to hang when
> >regulators are enabled or disabled incorrectly. [1]
> >
> >By skipping this behavior except when the BSP only parameter is
> >present and set to 0, we can preserve the registers function without
> >creating additional problems.
> >
> >[1] https://gist.github.com/fr0z3n-cs/047b24a6fd430e816fe02a877ad7ab8c
> >
> >Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> >---
> > drivers/power/pmic/rk8xx.c | 26 +++++++++++++++++---------
> > 1 file changed, 17 insertions(+), 9 deletions(-)
> >
> >diff --git a/drivers/power/pmic/rk8xx.c b/drivers/power/pmic/rk8xx.c
> >index 95b71d2fe49..614d749d5ff 100644
> >--- a/drivers/power/pmic/rk8xx.c
> >+++ b/drivers/power/pmic/rk8xx.c
> >@@ -293,15 +293,23 @@ static int rk8xx_probe(struct udevice *dev)
> > 		off_source = RK817_OFF_SOURCE;
> > 		init_data = rk817_init_reg;
> > 		init_data_num = ARRAY_SIZE(rk817_init_reg);
> >-		power_en0 = pmic_reg_read(dev, RK817_POWER_EN0);
> >-		power_en1 = pmic_reg_read(dev, RK817_POWER_EN1);
> >-		power_en2 = pmic_reg_read(dev, RK817_POWER_EN2);
> >-		power_en3 = pmic_reg_read(dev, RK817_POWER_EN3);
> >-
> >-		value = (power_en0 & 0x0f) | ((power_en1 & 0x0f) << 4);
> >-		pmic_reg_write(dev, RK817_POWER_EN_SAVE0, value);
> >-		value = (power_en2 & 0x0f) | ((power_en3 & 0x0f) << 4);
> >-		pmic_reg_write(dev, RK817_POWER_EN_SAVE1, value);
> >+		/*
> >+		 * If the BSP only attribute of "not-save-power-en" is present
> >+		 * and if it is 0, only then would we save the register values
> >+		 * for use by the BSP kernel for use on shutdown. If the value
> >+		 * is not present or not 0, we skip this.
> >+		 */
> >+		if (!dev_read_u32_default(dev, "not-save-power-en", 1)) {
> 
> I not find this property in device tree or dt-bindings.

This property is in the vendor kernel, but not in the mainline kernel.
Unfortunately users who switch back and forth between the two
experience problems unless we care for this variable correctly.

Thank you,
Chris

> 
> Regards
> Peng
