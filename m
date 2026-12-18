Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D07606A68B
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IejT+c9w;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KcbraRSe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BC2040C50;
	Fri, 18 Dec 2026 09:31:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-FkiDrO8Jbg; Fri, 18 Dec 2026 09:31:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6CF240CEF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586287;
	b=JQ90jQ+MHDw8Mo1NHuOHrEeQyaqTq1oWiLdrklcEfXMOo4P8rmxFq7+ru2AQevWUHfhe
	 z31E419vzBBNiZSja0uOI0IKIkiaHsj6AB93qcKoOJ0tZ6QHVaeRHFKfJtWMNftjShfrT
	 qqePXgSnmWsD9K68k1BLPw+QhJZs9Dv8s2dsef8BMqPXIhNMaM9cIKxALAmDnVetmfsp5
	 puLomLCB1xmCJ446CiWPki+BQlAZ7jM9Lvg7fI33vHbVtrmco8PxEGPB+beTvEhtTq2Va
	 Viv0Z1JyXMKfGKHId1fa8XdpgL5RjSFurK1mSiuEA95xASJjA+2a8PNiyf9KDyFvuMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oFAK4DsW98JLbG1YivgSA9Ld6sos43d5HQCq0w7xbEY=;
	b=JuHrqiwL4Rdp7s+KtgZJ0ay4Q1zH5WQELe4hpjvjQoyTkYEd7/Om/sGs8J4jQ7/wWw0C
	 bu9K9CjnfFdUcNwt2NXrKV9NswGPIkFR2h0XptIlXJdK+3N3TDDtrnx7zWMXXER8hbOKD
	 BWASEAln4zsh/IYQUJm/M15lFoc/Z0apGyHV0Wi0DMdEiGsqiAoyI7UiIC1aqEkg++xwq
	 RD+8r7YhmG3Oh09Ty4RArHeo9y152oQfBMY9amxXR6eNC8q6WbzLSH8xiaJJtRWwPMkpB
	 hcCbug1DYs144uhuXZflWJp+PMnLCO4uhKzq12bLBr5lzMzGyi86WDvI2TJmpsucRuA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797586287;
	bh=oFAK4DsW98JLbG1YivgSA9Ld6sos43d5HQCq0w7xbEY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IejT+c9wfG/EgE/+O0Emx+qCI7pXpXI5oI4SW5tVGqQB+UuQ0VPd1skiWSTgH3mgq
	 jRiScpBsQ8ZzTQb3daXiYCQ5nYzzJK9bJURSHDh9ixY9zrTQKge5KKJWzLd6QpOrzz
	 ZfMnKo8S3Ogv3F3LQLiArqrVUl4a3iZqL9OQuLq9i5XfGXF4B7KSacF2177nPmko+/
	 +a43DYpCqi6ZqZXXgnuUy6eZFBCS+vcdoNkkJgUQcfd9rNiQfELwTjK4Zja8OfT0gw
	 Wrl3amDkiIbsBp7KV4fay2jJa84B6TDiTrzpZGm6eTjbAc1+eA6dzkI4RmLCH6F5Dw
	 15w+0oggrl5iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6CF240CEF;
	Fri, 18 Dec 2026 09:31:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1B28D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C333282209
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VrT3Ggg9riGd for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:31:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 54B378122C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=KcbraRSe
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 54B378122C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFAK4DsW98JLbG1YivgSA9Ld6sos43d5HQCq0w7xbEY=;
 b=KcbraRSepoBJlAWaGaIq75oIeXGgoeVTImKTJ44pUKri/1cr4yP93zRgE6I7Ee6a6QFnEHgArOjrznjvcD6kLrnZyoXBgAsrnqrSvpZOtRIh3rloCLKz+tMeQjic9oR2vN2ZsxgcevTwLAtSZu5pr73WcQw278L4FRwq1SdY8Fk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by LV2PR12MB5797.namprd12.prod.outlook.com (2603:10b6:408:17b::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 09:31:20 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:31:20 +0000
Message-ID: <303dd41c-77b2-42b3-b2c6-2c487c288bfe@amd.com>
Date: Fri, 18 Dec 2026 10:31:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xilinx: Enable wget command on Zynq
To: Pranav Tilak <pranav.vinaytilak@amd.com>, u-boot@lists.u-boot-project.org
Cc: git@amd.com, padmarao.begari@amd.com, akshay.belsare@amd.com,
 Tom Rini <trini@konsulko.com>
References: <20261214122105.1490182-1-pranav.vinaytilak@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261214122105.1490182-1-pranav.vinaytilak@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR16CA0029.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::27) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|LV2PR12MB5797:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b8822b3-c445-49b2-24e9-08df5ce9ac5d
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: lBaqJspBvqrN1qJS6WJoRZShWTriIwq3TpNrKTSTPKM2kvddponmeBDk1csis46T3Wme9W3u/DD6gs5wqiq5CpNH33MwUaTAWLaqHaap5sW8KKgjTJA8P9PW4C93DHEs94TZBoKwTrxCq1h/k0+HsnS2orPDTTskGC+ds05RunYwioTTWRa/57Gta84xrJU9RT+ft0RggiLNGZk0qNWNb/gcQA3LTGtaXzhkxKHF9fdKY15trr69O0T2rzjrNEo83KJm0N33K7BVVuK893328xnS1qjJjr9mEm7i2avOfkrtNtS9apPsY7v/djxrwsFgy1L1bSwRMxbLZmGjqe+MVArvo9+6kMlGP5zjth+3XlQ6z1ey0PVlCGJ0aIMGwQRqXqpW/Emwkya/ZH/BpkNsKstPHU3okAv3Hldy6vyuH7rhYQTDp64m8XQ/lY0bms77OWxt+mY/lqx2/8+RowVtoVeKTut4q5OnFEXYd52d0q7/CoA6HowQOQCs5K5S+yEh+c+CUBp9JpJi06MrJ/J3MwLk7VxNlnEp+sDz+cZodDZ0AUEMQldRDkf4g6eJGzEGDyPfef81Ih11bRkcGzGzxYAANajneSy1joerjzQjFry9V5atgxA+LzWDDMpbQGp3ll7atFSav/5+GTY4/Wn+oS9gskASE0mgkLDSYi1Uyuo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nng1Q1ZoNmdWZ0gxRUtLR09VakhXU1FJbU41QndTQVVhQUIwUUc3MUNTL2JB?=
 =?utf-8?B?UWtMaTMydjF2QXJVZ0g4Wm03dkJ4cmc0UEZFUEo0SWhMSmh0U3l6NnhJSG9K?=
 =?utf-8?B?UmJaS1EzUEtWMXFzR09HdHZ5b1lwOGQ5TkMweHpvTzVwbEV1QkJheFdETWNa?=
 =?utf-8?B?VlMxRTBNQ3BMOFNLdGE4TnJGa3ZEU1d2cEdpaW5KSkVEbWNsUm9pS1F1eWZ0?=
 =?utf-8?B?MGxMUFYycVhlV3dGRG15ODRnQVRwbmlUTGd3SlpTN0YxS3ZCY0dET2UxVU5S?=
 =?utf-8?B?dkhJRDdIbmV3S2RUT2pqc21CcHRTMWgwTitJU01samNCeFd2OVd4RHpwcURt?=
 =?utf-8?B?SmdqeVlIeHpDdkpaaU04MklPRm5Rd1lOVUZPUGJ5MnhIeUZZOEY5SUthZ1JD?=
 =?utf-8?B?QWVORS9QOUVwZ3ZGUXhFZFNNdDF3OUtRZEM2Rzd6WTFaRXF5SzlNaExDbTFE?=
 =?utf-8?B?a2VYYVdxL05GMEN4RTAwOURNTDZtbUVGUW9qa3c1aHUvaHlZWVlkdE1EcW9l?=
 =?utf-8?B?T2tvTzN4SHdFRWl6b1pQcko2NnRUOG5tYXNlc2poZS9NekJHbVp5RHhDc0VM?=
 =?utf-8?B?V3VYcW9TV2ROK0VyNjhoci9SWjhzQVpMSDZJNDZLcVpTNGFLei9WMXRXVHhx?=
 =?utf-8?B?dVFKR1AreDRneFp2NFRpRDY4YVJ0dzlEWFlER2dmVHQ1US9FeFA0ckVjcHk5?=
 =?utf-8?B?ekFzRldTMFluemZDK0J6Nmk5aFVIWDFhOTJTSDlFVlhHQ0xiaGUrbE1kRENE?=
 =?utf-8?B?UFlZMXlyeE04QWh6cmdmZEhJZE1pZE1LWVdlYWpTTEZHcG8wNUVwNmo5VnBF?=
 =?utf-8?B?UnlNV1BtWTRZWWZrRDJ5RlJ3SGNOUHhha3h4M0ZOd3BxaExsYkwrbnN3SG9F?=
 =?utf-8?B?NXp0YkQvM21EQ1pnNVVzeEdySGxBdFRVOWZCRElBYW1tbHhNUUVFTTRiSUln?=
 =?utf-8?B?bTVRakFYMDZ0R1RISkltOUJ4Y2JJeUIwbHlIVndBM2ZLcDdwb0hiaHQ5WlpM?=
 =?utf-8?B?LzNXZ1duaG1yd0xDV1VGTTZOYTl0K2svdldGMkMrbW5ieGVLWUZDTnVwaXJZ?=
 =?utf-8?B?RUl5RmhmajdNLzdqNjZic1dWWTlaY1pSRDZjNUh1S1JvTFB1M2doNFQwVXpB?=
 =?utf-8?B?UGVudjBMbk9HYWUwQ2dTWm9aZFVSRi8vazlNRWIvSjJ5ZjhFTjkxamljeEJK?=
 =?utf-8?B?Q0Z6TkxWZjhBK3c4d3h1cC9JTThkSUtjSy9Pei9EM2NDK0R3eklhTm1NWXhp?=
 =?utf-8?B?eW5JeUV5WExOalYvMjd5c0NnVGZnaUtucTRWZFk5eEgxU0JKN3p3b3BUSFJV?=
 =?utf-8?B?NVZ5Z0cxb05LbXB0UXlQSUlWbEdkMW1PZEkxRnVUUjB1OS9JNml4eFFOeDVR?=
 =?utf-8?B?blVaZXdQYTNOSXZuQ0lUVW1COGtUVXgvM0xrVHVjMVVTcTdMRjQyR3kzRFd6?=
 =?utf-8?B?T1YzTmVkNFJMa1dueUtmZ0E4RFNRejgvMS9sUFdITDRkelJhNmZVZ0I1WnVD?=
 =?utf-8?B?SU9NVzBGdUVsaldSTkdzejA2TzBHZzNvTE56NnpjQ1pxZXFUQUNtSCttZFR4?=
 =?utf-8?B?QlNkSi9SaUtiZUI5cWtGSlFIdHlYNG8waU1MVlVOYVd4ZTdvTklMYVVzMXV2?=
 =?utf-8?B?WjhJUjNIS1Z5WlRCNCtNUlJNNVZzK05sejdlcTM1NUZRZ0hXLzFmcU0vZVFo?=
 =?utf-8?B?RzIvQkE3VVFKMXRCYW94L0xWUCtLU0FCZWhyUEYwcTNuUW1hTnJIZlh3UzAz?=
 =?utf-8?B?RGtBWTRZN21idHdQREJBSElZTE56eXhLS3I5MS8zNUxoVUlmYWR3eEwyMGpw?=
 =?utf-8?B?VkhSVnZaS1Z6cUtvblF3VXZTUlhsRWdOK2lkWW5aeElhazVPQXlIZWRJU0dW?=
 =?utf-8?B?N3Q3c2tHU2IxOUVvdHllU2JWSmN1MGhuWEVscytKV3hmRU4rQVhNTHdZUGR5?=
 =?utf-8?B?b3JNczFMQTJTQ3ZvSVk3YlVidFd2cms3NDliZnJWOVpkL2lMbnZzdlVlajFx?=
 =?utf-8?B?NzVNTnBwRHIzVFNhVFlFZlhwbWViNDFveE43NTRNZnJ1RGR5allmVFlNUHov?=
 =?utf-8?B?SzJwaklGQW1LbFJpdVV4VGlnVmNJZUttRmF2ZEx2WksxN1ZyQ0ZEenhkczZ1?=
 =?utf-8?B?SGlGL2Jhdmx3VmkwdWZhdzJzUW5Xbm5Ca0REdVF2VldaSXlGQ013NVN1b0Zj?=
 =?utf-8?B?SjRDbk5IRDFjeGVVSm42NEgwTkFpYzJHTGhQSENVRnphRW5wQmxKV3ZVOUJ2?=
 =?utf-8?B?YWdGWGRLcGt2eXBRaDZWN2YyTjNSU2dqNDdjdzJBc2tGMWdjcTlvTmxDbmlz?=
 =?utf-8?B?MnRJblZJcStFeWY1QWs1blgxak9TdHVEanVKUEc5V2VlV244bXgydz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b8822b3-c445-49b2-24e9-08df5ce9ac5d
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:31:19.9554 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ueM10FQ5/Cx1GRH+d1frbOQ2pLsfxCG0uWA6s9h42Swt5dnPzjNxe6LLHiMdcrqF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5797
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 13:20, Pranav Tilak wrote:
> Enable the wget command on Zynq. It loads a file from an HTTP server
> into memory.
> 
> Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
> ---
>   configs/xilinx_zynq_virt_defconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/configs/xilinx_zynq_virt_defconfig b/configs/xilinx_zynq_virt_defconfig
> index 6ae6dec55a0..94489838125 100644
> --- a/configs/xilinx_zynq_virt_defconfig
> +++ b/configs/xilinx_zynq_virt_defconfig
> @@ -70,6 +70,7 @@ CONFIG_CMD_NAND_LOCK_UNLOCK=y
>   CONFIG_CMD_SF_TEST=y
>   CONFIG_CMD_USB=y
>   CONFIG_CMD_SNTP=y
> +CONFIG_CMD_WGET=y
>   CONFIG_CMD_CACHE=y
>   CONFIG_CMD_EFIDEBUG=y
>   CONFIG_CMD_TIME=y

Applied.
M
