Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A64606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EUZUyd0K;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uSmJDgdo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE46281ED8;
	Thu, 10 Dec 2026 14:23:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zI634DSNWWwq; Thu, 10 Dec 2026 14:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4175881EFC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912638;
	b=bo1rQ6JBb6kUweu70N46xzh2H4uf2bs4Q6fEmPiStAjkrrf2FtvK8iMMMaLN2T5KuyLs
	 fH7qpGnQsfEluqK4KHvN7/OCCf/j9BehHmzGvDJnhuAfSLWjdDYW/t6fB0v/cU2a2KicT
	 IrGhlH2/ib/ky7eusm8HH11SL6IUz7XD6w485L+fLEcbwPLoSIb3mrTTldN+IdfERoGb1
	 Mfvq6ckHSvLfWitfy/EhHUYnKSN+FvYbINRCnqek3J+GHqSb6UsheNZ1OZqAdq8w+TDif
	 HJxlgBf3CzgwRv9aPvYWVO+PZ7AoLBSIgobnklCR0Gnav5D7uVEXFbpmGndFqCk2D6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912638;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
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
	bh=DZHXUTQvlrkbhrRBzSkwtpOhqdqSujbDi0N/2BQ2GtE=;
	b=BUxlmHB4WpljSFcLdQPl3AbTukVvtHXmNOxj42eK2At/Wret7aZhhz3+1mSgidURqcwC
	 oanVyZZUJz+OWofOGJo/HaHjUZpKqMxKCuIYjxTsH/iKbcmgnqL7Ozezi8lpEcTgb3BL2
	 UbNAFj4eWgtJiUfY/H9fd4+ve4+Jl/uOEGfikmGfnLxdfmyp33jDq9ncNKrxN4f5WZmWf
	 H8FQAQO0GUeXOYp1sF5LhW/Eck6Traq6x7HcqKuZqFx9r2fMo+H3uHUM4HkQyvUgKphEl
	 /GHP/OGRfoexNMAqpZi19tA5O3GGs5gcUq3mV2rE7TPZA/zffDbhg/e433aOUFiVUcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uSmJDgdo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912638;
	bh=DZHXUTQvlrkbhrRBzSkwtpOhqdqSujbDi0N/2BQ2GtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EUZUyd0KlC9q2F5tMw83qUHgsiccpsATBzERcklwyI/zZd+W5anAgo3jBdYVlCDbF
	 WQzJjCCXgQajYnnewasuCWOPbvUCpf+jnO8x72FP0RPcs2a6fZ7JPpynr+zYW6TgCj
	 anEi439usu+JLrpQ5+g2kCvswQfvjcwlyKiD/47Yw8QL84JgwXK3wnHhlsHJQv6KRW
	 HFaYpeKJGmCEQXcp87EpHyekKW96q7JWFjbNq0neVX5+zVa56dNo8w4GHkrDiV5T0Q
	 KFTIS6NffuxmDK61t1scsKs1GDA/ZOqxEwOtbDVBRXSTPUm3Y0Ii4cfbmizVk7qOa0
	 Z+gUj5p+pywHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4175881EFC;
	Thu, 10 Dec 2026 14:23:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11139372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F287381F70
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OpREZdnrMhEJ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37AB081F60
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=uSmJDgdo
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 37AB081F60
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DZHXUTQvlrkbhrRBzSkwtpOhqdqSujbDi0N/2BQ2GtE=;
 b=uSmJDgdosYGYRHVZMVoI1sBpCEnfK1bKgWjOdzCqtfH2OF9QV+1LWFVhqsdet5KPwM1TOAMvLiTlUrhUdh5v+RWY5ZcNC1xyWEsWMOTsrr7OliFRF5czCZCXTvRl96nKHIRlplhTTEMJGnebZRowv3z7B2fgHZvNMGUJFhNnIljzl+xZ6JnNfe0C/7EPJBt031QSvpr0vnab240uIrSQ/hZThlyaQlZFyC52DNnDLtm7EEqpycKxB2cKJRTpe6jHog74Hygo+1BCpPlObhsBQ/4we09x0gf1hL8aKxPToIvVTm2WZnTz4UOh/ojHkdi8k/pr2IyNn4OqiykK9ijY1w==
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14) by TY4PR01MB332499.jpnprd01.prod.outlook.com
 (2603:1096:403:702::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:30:06 +0000
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514]) by OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:30:06 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH v2 1/4] clk: rockchip: rk3308: Fix VPLL1 parent rate in
 rk3308_vop_get_clk()
Date: Thu, 10 Dec 2026 09:29:51 +0000
Message-ID: <OS9PR01MB1577460EF33E28513D7C74F8EC9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0050.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::6)
 To OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14)
X-Microsoft-Original-Message-ID: <20261210092954.158427-2-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9PR01MB15774:EE_|TY4PR01MB332499:EE_
X-MS-Office365-Filtering-Correlation-Id: a89358da-9e72-4bf9-2a30-08df56a02ce5
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25010399006|8060799015|19110799012|8022599003|37011999003|260925184616899003|24021099003|23021999003|15080799012|5072599009|3071699003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?FX3rlZtwos0i2cGDsbhEoO3+sFjafyBt8hdJB9Kn5faJoNJ1o9LilrGdqDVK?=
 =?us-ascii?Q?LvNJYlPf0+RZ01wvXp/z9QVOurdPkIh4r/4KLNN3FWArLfRLV1Ux+9ExxjvP?=
 =?us-ascii?Q?Me9+JspiaMqeyzM+WW8Lt1pDOx5qxOFcPKEjPV5WpbPb+us017zgq6ik9JG5?=
 =?us-ascii?Q?wcRfLYEQ7wBHR0XbE0+YWRNhl7Ycd1SRZ/h3EQQ4gBX0Eyeo48vnKY8xuJjc?=
 =?us-ascii?Q?E+5rzBcxtQ2TVEMxc9qRYolrkhwKZ7W8AINpLSIKl3LehAxmDZygTz1MD7cI?=
 =?us-ascii?Q?ldo5bcNhi56mQot/UXnYs6CJZnawobEegbFC5jDAuSjZ3ZNW4oU3P1eXGEKH?=
 =?us-ascii?Q?3+3vDd7cgl7GSs1LhqzSlmeCjliC280XU7aYs+iqO9vRUfHYxlyAEHp4RdYh?=
 =?us-ascii?Q?EhrDBprtlpCSOb238VW+1gZysMNFqWcp/ezfvSbGJvjA+U6H3dkWtsX8Wg8A?=
 =?us-ascii?Q?O20s+mIJoJ5ZxgE1rGtCZUBwmAKEG7mgK223X6L2sZGkSHT50VKPEVXNvkMF?=
 =?us-ascii?Q?sANeljZYqIdRJRcpfoCcJYxE3vMvwX4z3YGDVM95ZVj8wx8O5o3IiauMUzof?=
 =?us-ascii?Q?VoGq0DnyIxNaAO9ID14YZRixd10MMfGMuqffm0JXbItDB7wp21/e390+kRBC?=
 =?us-ascii?Q?D9loXfMReFkT8nMavPavZ1PcyNUUKo4oeo6SXL7rvD3W46rkmeKj6javtbtR?=
 =?us-ascii?Q?6pWfvAmiQQeYPoSo1BW1EHUAEl1yUrBLp1GBdKLyn+cJQu85t8y1w1KQlfw1?=
 =?us-ascii?Q?ggL3VfmE2mxIv8YZJix3kimH2yniUTdlbFpaXirFZJia4J8wbMWAFNgQKcuX?=
 =?us-ascii?Q?LiSdVsEbeY8XGCChGXlkj+Xc0llk0zRX9230YuivUj1NCg3AwR/srmY3/sfo?=
 =?us-ascii?Q?DETjpk1G/J6WJyyZNV4ywMVkBk2CFj/h3AyQINUXX6MuTdV34AfaZ/XveYcm?=
 =?us-ascii?Q?RW4h4mp+99KyQCVziHOCKR0KTM2qvje+okyhjY6JkFYwmUL+H4RtG7TWL4kR?=
 =?us-ascii?Q?ZAc6?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2gXQjq13pOi7tHm8dDtUIV7vGtzlSzHypZk3XwqQtJBI169Vf/+ymg3SvjYG?=
 =?us-ascii?Q?VqyBenxWznFdTkiU5GQULS8xgLbasdwMAUbDYY0hZT4iFG2nDxclQU//j2nt?=
 =?us-ascii?Q?7t9JpgkzASKY0jcXHhr5BhE0zt+5cSSJT9fb0p05kB2faRbNgW/W1nzl/y0a?=
 =?us-ascii?Q?B1baeaBRzNbkI+bfmOAzjpeCW7BDxA3lK5p5PaeLQlDT9Q9kDWW5vS1/OAdo?=
 =?us-ascii?Q?db9k2nNpFNB5W8lHk0V7vDvhaKyiI0i7/S76kOzCAFmQ2EXp/ZTLko0jgW5Y?=
 =?us-ascii?Q?0OtkzW1k4+f8qgQoOyEn6Svj9pAF6eqPokCLmgQuaLIKvPRDMjfKWw/Txu6U?=
 =?us-ascii?Q?WRkax+0jNvmb9kHvEtqnZ+gRN1iKEu6TRQEwD16a49n9Py0vJ1Qf74mWxsSo?=
 =?us-ascii?Q?D0VDtYSDfydmYyZcSTKBi7XqMy7lZpwVADTRDAjMsVEorTc7pxs/SltJI8Y0?=
 =?us-ascii?Q?/UFS2lGrrKmSpeGD41r1Jd71O7li/C4N7CzqLxxaL9p/SGFCV01rJT5wwWgp?=
 =?us-ascii?Q?ArdyEoSmBS/NKhC6xHmNpcOOPDl+FJ04HVEpYOykGRf9j3eXA/SxS5+yHE/E?=
 =?us-ascii?Q?+GPLWpbn1Mldfjzic7OhQvQU9LeaOI5WZ6uzm5OLd9P4M+i0s/ZG3Nbbpwy1?=
 =?us-ascii?Q?gQh+SPAEf8fU92z+SvZMDoCaVbXflAx+obl+pUdh2AHdqXuePl/sb4nDDszQ?=
 =?us-ascii?Q?x2ccIivKo/1XfINYzZmeA3BNnXxSshleTGh0aUgS1oQuXmNYvd+1Yl7Z229l?=
 =?us-ascii?Q?D+mncUqLVzMG2PORw/dBqp/Wn+1FRwspesZNfUD3hJtWg+eTXJAspzd6Q73r?=
 =?us-ascii?Q?RiGhrpiqStl4ztLQ4W0JIBevEHLu4S0oI9mMY1+4TXaKRmLMqpCYMvJJey6q?=
 =?us-ascii?Q?Lqy8D6JPEQ7bvJ+RDfnoOnnBqy9c+nXI99424SAikWIeaES9tgarLHlrjYeL?=
 =?us-ascii?Q?cPZRh9NshwKoMQGSDszpq/1ZLL+TqNSWHP7VAV8BoLPAzoYZJZ+AzNivb5t5?=
 =?us-ascii?Q?QDmwSnVLHha6Mgfhk2JTu43sMKAuhd28fzP8Ifws8mjQ2WTYL4QTY7tynV7E?=
 =?us-ascii?Q?ICCwhOX4qCpdBiVeP/Xe2+ZRCf2FnV7ugHmCeukMf42WdSNVrZDs/jK4TQHD?=
 =?us-ascii?Q?9C2rjMKe07S7SKEEZFW765RsPuRt+xQS+oF/Gl8nPmbijo0tJTbxgpWxWbBK?=
 =?us-ascii?Q?s+jF4jmH1Rd0HUXNGdntpVnEteWRqclkBqqyqwp/9JmakP//woGyVF03JJrs?=
 =?us-ascii?Q?1ARLchdNwKDp21u5OqTifJDB6c2PUtzoXQBiBQLVoCDMRGN6tujI0O6hnpL4?=
 =?us-ascii?Q?1EbSNVPDt7eYEk/ARlqnjR2XBokqNqz6ssmSI1Y/HtfflV9RW7/hNwi4eOyq?=
 =?us-ascii?Q?Om6w+fOzKp/9FE4l8vNeqwslKc4AopMT/jud9SKVIhqbR+IgFHvscKSmvjnR?=
 =?us-ascii?Q?ZSyXB4GMi5COvacHS09M78gMwwFqoMoa8ayv/jG4CFus15Rwf9rvIg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a89358da-9e72-4bf9-2a30-08df56a02ce5
X-MS-Exchange-CrossTenant-AuthSource: OS9PR01MB15774.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:30:06.1498 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB332499
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:54 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rk3308_vop_get_clk(), the DCLK_VOP_PLL_SEL_VPLL1 case mistakenly
reads priv->vpll0_hz instead of priv->vpll1_hz, causing an incorrect
VOP pixel clock rate to be reported whenever VPLL1 is selected as the
parent PLL.

Use priv->vpll1_hz for DCLK_VOP_PLL_SEL_VPLL1.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
Changes in v2:
- Add Massimo Pegorer's Reviewed-by tag; code is unchanged.

 drivers/clk/rockchip/clk_rk3308.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rk3308.c b/drivers/clk/rockchip/clk_rk3308.c
index 97043b86..e0584cdc 100644
--- a/drivers/clk/rockchip/clk_rk3308.c
+++ b/drivers/clk/rockchip/clk_rk3308.c
@@ -571,7 +571,7 @@ static ulong rk3308_vop_get_clk(struct clk *clk)
 			parent = priv->vpll0_hz;
 			break;
 		case DCLK_VOP_PLL_SEL_VPLL1:
-			parent = priv->vpll0_hz;
+			parent = priv->vpll1_hz;
 			break;
 		default:
 			printf("do not support this vop pll sel\n");
-- 
2.56.1
