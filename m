Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18367606A686
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X2TcXc0T;
	dkim=pass (1024-bit key) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=mZg3ij6P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAA62405CF;
	Mon, 14 Dec 2026 11:30:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8y30_U4CHJOn; Mon, 14 Dec 2026 11:30:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3983840667
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797247851;
	b=DnLV7C6bP2eICaTqKkJwhpNbGEzVEaItwXtZHBw1oCGEnSOR2rytjT01m5SkC1ZWTeP5
	 1YRU67Q6x/QDJys0z3Oq6qzY/LewvauP3WEF4ZRRm+r7hnZLUQY3XCMU/lqwj/OoQDFvt
	 PkezSCNpAZTxvCxNdIHzdfkcFFheavt5UW/gD6QgjZEjGkNl6vC8ExfUEynnmx2kQYw8J
	 B/8e/hTh/aoQLdxfuhKTImcgoid2OYFMT1gtFhOVQMlBMX3eb+d3r3QrpDQBS03F+YcUo
	 C+40n342/RvKepZTxnMG5kx+FbWV7n+DN7VYXNKgZ7vSE0Q6wYzInwsSthkVlvQE6kQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QBaAOLVqi8MU9NQen7nKqIEspugjljGI+OHRDXNWp5U=;
	b=Q97y+AJkSNZWrn7DRiJqfY1qTwIh1yoTrCyL0ACng0TRalylPODuXClgyf8Gz9S7U5xi
	 c0pR7HCdf9lZNJwHu/D4GP7znQJGykg8tT2CmwWrJ3mjFpQ+6WLw/oV/6M/hGNYHGaA7h
	 0VSkxp24YrjB1EC3e+XaXnzjOxZW3Ov1H8lqnsNuXgVb6cnnn53yxaB8smIdWzncwSf2S
	 IpK/kVjw8M/JoIGRIKJ2JRkdNAtUAGvrbx60hkRT8QU0rgB6ymrASaDa3EUoHBCeLNnse
	 F2A8mlQEnuUM4gHUT8aYibf3IdArZvdzCcaTWHUupoLZZutLUQSglh6B/cZaZ983tPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797247851;
	bh=QBaAOLVqi8MU9NQen7nKqIEspugjljGI+OHRDXNWp5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X2TcXc0TdOb7jigjc3pf/dKjbTI6ZLSWIG22AiE+bet3AqIFkwNng+6O/t6LBTQoV
	 MfolsxmrQNmu8TTrbad+hI5twzPR9JV0Sq3XZViP/w8JlFPp4EFhHOW7QI2is5JJHX
	 VIDttk3BmVGHAhN343V9wXX3xhl36spHh1Fnh+XiWrfsmnK/pRp8fDivQddfR3Zdz8
	 GTMAxhX6RXzDqhhzeky7idYUdMO6wke7QxE983kT0PrJ8nYC8F7594DSApihhPkUy0
	 pzn698L1v2TGQ6GmMaNh5pQggug6MfhnGCgB7vmiGJo7wYoe1xNp3eJFVc13L88yHh
	 +kdGh+RGC6jhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3983840667;
	Mon, 14 Dec 2026 11:30:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 866CD4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6CB4880E09
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lyQZjNv3qAl for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:30:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D97680DAE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.111.113
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.111.113;
 helo=de-smtp-delivery-113.mimecast.com;
 envelope-from=francesco.dolcini@toradex.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=toradex.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=toradex.com header.i=@toradex.com
 header.a=rsa-sha256 header.s=toradex-com header.b=mZg3ij6P
Received: from de-smtp-delivery-113.mimecast.com
 (de-smtp-delivery-113.mimecast.com [194.104.111.113])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8D97680DAE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com;
 s=toradex-com; t=1797247845;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QBaAOLVqi8MU9NQen7nKqIEspugjljGI+OHRDXNWp5U=;
 b=mZg3ij6Pnn1sXMlr8wJlEkx9sZ1zLZ/UwPwyO1EJJMzhQIflxyeZXepIO1mHNtwQ+uQdLx
 gRwqdv9I3IfMQhnXbD4LyKylvAAansDnS6Gx7ifW2WRIvtDM5OcJuTBDnNRmXJ/taObHvc
 ytS0kXynoFN5Lezbal6Z00878t1wMrE=
X-MC-Rep: binary re single
Received: from ZR1P278CU001.outbound.protection.outlook.com
 (mail-switzerlandnorthazon11022143.outbound.protection.outlook.com
 [40.107.168.143]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-92-F8k4JGzENOWOoQlJ4dTCKg-1; Mon, 14 Dec 2026 11:30:40 +0000
X-MC-Unique: F8k4JGzENOWOoQlJ4dTCKg-1
X-Mimecast-MFC-AGG-ID: F8k4JGzENOWOoQlJ4dTCKg_1797247839
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 ZR1P278MB1088.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:5b::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 11:30:38 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 11:30:35 +0000
Date: Mon, 14 Dec 2026 12:30:33 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 9/9] colibri_vf: leave the USB clocks to the drivers
Message-ID: <ax_TWfXgybkWYNEg@francesco-nb>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
 <20261214105542.2553543-10-mehmet.fide@gmail.com>
In-Reply-To: <20261214105542.2553543-10-mehmet.fide@gmail.com>
X-ClientProxiedBy: FR3P281CA0088.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::16) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|ZR1P278MB1088:EE_
X-MS-Office365-Filtering-Correlation-Id: d5388395-623c-45b8-5f4b-08df59d5abe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|23010399003|376014|366016|18002099003|22082099003|10067099003|261026121527099003|56012099006|4143699003
X-Microsoft-Antispam-Message-Info: Ja4Inw0baQ4xP93NW0JSfjdpRFcwy19F8ceprs8g+C/+vg/ZaChoZyl1W61awYF6qq/c1Ds+PvmP7pjLYZPBbMWil0adZWq0CbqxWZ8Gjno9sRVWrMQpTCl1spRSQBctSTVHo3Gp7NPI0YYKWrA2WZm/6jTSnMcSjLc23YCeudMenw7IBg/yxcA/b92rQgiFE7n+6GeQ6AoNw6rKtIU7OIpidzoQMAQ5nfK7cSMfTm8VyvwKLLkJ8fPiVetXfWXkmwaaQIrJxUTlKb9zZp/5fTkbYTjha3YRSM3a0c90c6WyzIrhZG2ISBHSofWyLCPyfMmwDCMK4Kj9bmr1+pUT6X+9Rw6XtU7f3Pj5kFez9dhmLpR/K0hPcdJnPahbsv1AzrOscRODQv8kmULnqZ0nI//IaBBrrW1iPpH82GRsHUCgxkmH6lY85r5kMO8Du0gGCZ0QCTntlkQMvkkxRck8zk2JOBr3/aRVVvuQmhbR6ViA9QAXgGOHiuuJBd06wWr+qRcNhqm2pX6h2iMinXvNmvtgTfgsc3KfiCaDowt+IL6ThVldnW79fl+gMuJlj0L0PhCBFkS7Qgp5EWkxPCbaBa9lFqvTW66BARNuz0iR88jFlmtleW6gOOYIrtNjy+NpU5thcUHQA9gZqHL2ZuPy7fcbzpjt1FTj+wEbo+vRtoc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jJOcl3zvE0a+EUjz57X00fdZLJUAPFns/5CPzu44GnKs1/Thj0lH93+i+Ta0?=
 =?us-ascii?Q?rtat9+UUqrIfoio8MR8VpjfTgLr2KCSowSr2kmHdmMIIvFGbL+/3BugCJMhP?=
 =?us-ascii?Q?J4V4mt5ZQ/cTXhYgT+qK6yIcFZ9PK/UQeSm4r1qyY2sST6QzjQDIKJo79rOS?=
 =?us-ascii?Q?k1fwY9k/kc30VCk7NPydGzoS+CL8WVJcruE1evAtBYMaiQ7t/4yc89Zm46Fc?=
 =?us-ascii?Q?mWhKNA/E/7ds06wbV10JaKMIhNB6nNSEVOaM1FARTXQGJ0H3CTYtInQBxLqK?=
 =?us-ascii?Q?3lZJeWPvjX+3JiuEbePLplPEI3GNtYRfr09ndNs488au30Haz2Wkn7AkJ02R?=
 =?us-ascii?Q?XA56QJtArsRJSL34kyhm5xQTymdoxoTg/erGdAHMNsWgFIEXRt9TMHeQlHKV?=
 =?us-ascii?Q?C4SoLSGE9QY4xiAjOupc6qb5ElOHLMQT+3IDjRuik2HOgp0Ynvthl+/ZAn0b?=
 =?us-ascii?Q?uvrt/3FJI5YVQ4l9JpzAey3UYa5PsmVd4DYr357AA1+86gze5/EacRH2pxTw?=
 =?us-ascii?Q?v1X2+h8p9BkTwe/UFAP7cRJJb2C2P0VXqpEbl66cB2nNGGdAAYknf5rrtl67?=
 =?us-ascii?Q?r1hRtDvGeofpoK69xcVKxFOuFRzg+b2bMKIbsZhSg8+Qc/Kr4Z8DGxCjzJWV?=
 =?us-ascii?Q?ireCbGPloI3jW8r+KBUUZDb6W8C7MEIAsyF2AgvDfsNukWmOoSqrNaM3OyNG?=
 =?us-ascii?Q?SKobrZswVIpWyQwrisPuIaY9I4Yxo7j1MrPkMa2X/AQtysC8MwbphW6+918j?=
 =?us-ascii?Q?v1bKlsnsPKzVaer+MVUvtbyQJ6gGGtST+vuodxp7DmSGhndaXA2MFLiIUEc6?=
 =?us-ascii?Q?4JHnwwxPaHcbBkoGcppk2aE7Y9bSdyBrj89Fp2v/wTLtmudBpMoBsD42B78W?=
 =?us-ascii?Q?K2w6elAUNtbG+pKF+yXB4x95z6Vr33JfjwyRym8TAnk58mjUr6deSBjYl99k?=
 =?us-ascii?Q?vcno/WX6VZYvKBmOqXKeIdHs8P3cpIeghKk/N2U8fIDujlkFrM18zjZ2aYte?=
 =?us-ascii?Q?NJ68T1WzaN4iKf+SG96Y8z5CYfe+TZk7+lmsY8i2dUMTEYFGSLhPqYb0dwhe?=
 =?us-ascii?Q?QGJk5XZWo5hHUB4etptWIakNoytjP1Qvv4eoJHkXw+cuKDT9RWXt7ezXUvz5?=
 =?us-ascii?Q?ZNp/oIAwF0NIAOIH13coNEQITooSiFcyjZ57lD2i+rlmeO2hnxLHRIB1vABz?=
 =?us-ascii?Q?prj22MvcUZIO0ic2QPsXgwA13JJ/hReIt15irv0nrJcZoa5PbtMv6Cbrhis1?=
 =?us-ascii?Q?1lbHf6g5tKoc0tvfT7MEV2cJlgc1OEYTu1Qo382R64rrRpBWlyxJR03lQZ+S?=
 =?us-ascii?Q?ooeHpnGjGwS7pXVDKvaY4KbEtl1eSr9woj3M5VQVx5y5fEilSB40uJjLrVTO?=
 =?us-ascii?Q?PoUWUhSBwcxrQbYfw6ZkgUD5/6P6l8+jvDTWemmLIIPBWCm8c+Sk66woi+5y?=
 =?us-ascii?Q?0zE41bv+6h0KFgH8GejkWJabh0HWzSuVzuOXZkWLV+fLm8oC+mtYUtAibS1A?=
 =?us-ascii?Q?4IcHxNFVWgHG/1XcDdA7K8u+d2H16JY2x78zpzwaXDxe4I2jIIV1nhRsGthO?=
 =?us-ascii?Q?HX2gVL4nv/lFmLipxzHNR7VN2ycXr2vBzxTx/L0FQaFw2x9CWg/xEqxnp/r5?=
 =?us-ascii?Q?1cPM1C7aUdmmRu2MQ0QrY3jKqopEzBIk07FOfMll6T6k3fR+Qiyxq6scW04m?=
 =?us-ascii?Q?7N6jd/HZHjKDSV2kLMPffkf9JjTIyOVridc4kg29PrXVRxGM9VwMnLTLssqw?=
 =?us-ascii?Q?/NB/F5nyxVwfwqAQ1aErAkI3web6dT8=3D?=
X-Exchange-RoutingPolicyChecked: XEfBaWfSei7rCShE4d03OevDI9o/UyHv7WCnhiktZljL9Iqi5cbLdYzRpfaPHsO3Ou+a2BS5Ye5TCWHPNPqW2UT16q04X/Jp9zwcQF4n14eh2cfpELuIuO63rJTXLzZSvvAGS6NJleCL70SJK3iFqy0dDAsu+XJkUxPpm4Yh2AAf6WhSrHnEso80CdQPKWzraL2dyj4s9Otd6rOMg8WlD/g0+dG9VYaPZ2LIV5xDpM3vt6t2LLhxoUanKdJBXy3M52gdNO7Dt3q8WTS3G41CMtQomi5SAixHKEcTmB6RAEIhXuMqiV8CzrUykKMPgwInhUTHQC4vvTpfBXr8k6njQg==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5388395-623c-45b8-5f4b-08df59d5abe4
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:30:35.7779 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1B7ABuAkN1ah68ZKa3H2CdyT4lnGlO//e6boyNGuVMIbHPSlzM73bN709OlDHuqUf3wX+MOta1lKAvjDw978norIClzMg+i8VjazJ2cFxaA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB1088
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XmApug8uhShSm1up_RMt0_BnMFQKDc3mAVO1hGTqyno_1797247839
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:55:42AM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> The drivers enable the USB clocks now, so drop the USB part of
> clock_init(). It also powered down PLL3, which the boot ROM leaves
> running (bit 12, named POWERDOWN here, powers the PLL up).
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Acked-by: Francesco Dolcini <francesco.dolcini@toradex.com>


