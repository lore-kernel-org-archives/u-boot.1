Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F2F606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YG612Fay;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TTYiUwIK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1897A80C94;
	Thu, 10 Dec 2026 08:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jRUkryw7pvaU; Thu, 10 Dec 2026 08:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B5C280C72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890664;
	b=C9U+SdDRiHxFhkOhllFJ13vWtYcL6jpCC1qnrkNcfB+Hr7PJVq1B2nWny/meB/JKtR6D
	 N1xXQ9ZsmQnJPME5IAa+H4IU1N2rZ8Nm55EIPrA4ktL2Qy+AHPQoS8TmusRKgAX0RxXn/
	 8h7D8X1QW9Y1bll1OZ+xKtDa0u0bu18j7AE32k6hCc64RUEZItxUv3IxCJ/C18gQig2Wh
	 N+QUQWhAG3oF6yWJFKMIKCapf+ABm/rGpokH9JUqJaz7uEQQI3oWOrYLMhPZfRXmS0+xB
	 VAdHKyFcE26XDmyiVHObee+fAuEt47A+Scau6QUeL46fHZlmTpZRBoRVp+qFsQzTqyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zsk27xlmcSUCgiyMZYpBIXHwNyc5OVzmzBGXqggYJxo=;
	b=cqm4GdfX3dO21p3ZJyxg8uHHfTyINuP3vxXO9YpKzwBv4dWBrtOZMZApARopkYUfs2JN
	 1NuBySAbzod+qP2MPwfqeW2kqJaYac2TVqfoX5sCXf6RAnF7DRNQRW6dnqC58uN2fG52D
	 XFUfLeQNx1ub0LR2nGS5crzXZhc12mlG0vXe7zqX/Gne6yFQbgRVM/R/6vX27JHWCxGGE
	 JrpieOCygZ/Mon13CVp5iyHN1YE8xziOK9XligTEU4W3wQ0AeyQCQ3XCED+379lyrgMTt
	 14VP8RMS3xNRTVIQG6P7Myy4Iu6rZX8DqsnDZ6VWrbJ2O/iWfGlhhg5qCQToG5LUFhw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TTYiUwIK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796890664;
	bh=zsk27xlmcSUCgiyMZYpBIXHwNyc5OVzmzBGXqggYJxo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YG612FaydPGtfOXeZBRcXeHigecMv0EDimUcwcozMeOxSoOU1RUapsv605ISglC1k
	 lo5PX3N1y0gyh79X5+3HUTg4LHmGXSHqanpfi1RzzPrzpa+c/7/qmyZau9YHW34JBh
	 +mNuLNrhiyEVMsjBrCa0HpN80euwEAXx6tea7O4U0qQkCJ6Gk1cisMgwxQNbhpVUt/
	 IH1NrlIM/W77Jul7MoQ9H861eBMM5s3K2JzzQ2W1SPVmjmWxJV4VZJe6LuWezywjbB
	 aIw0EWlpGywjqMEiVDbPS8wg+cDPau7PEioMSSoko1wCiDqG+QpkVLXxWbpVIygV+J
	 72OLnUMOdY0OA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B5C280C72;
	Thu, 10 Dec 2026 08:17:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E81E1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E863C80C72
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id URUpQInnDM8i for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C910380C71
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=TTYiUwIK
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C910380C71
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:41 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jlQYY3sxcz8txy;
 Thu, 10 Dec 2026 09:17:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796890657;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zsk27xlmcSUCgiyMZYpBIXHwNyc5OVzmzBGXqggYJxo=;
 b=TTYiUwIKYJ6fkkLo0D8JPYkZ5vaA/VobxFQY9u82NI0l6jLGunmEwwlvBJux3li45ET4In
 QP3p9OreKiMlX/EW+tNcLGcq/c8J/Ru6AWy3aoiSxNpy6LrwxxHULN/T9ylVfjZQuYOEI3
 v5vtc9SNFREjdj+WtjwM/7LGZcr7EgVB+dAo3tGJDSRYcZR/qQIaSDOWlTUWi+eQp8uRsp
 c7DOe23ExOBTGmaJifC/my9c749e4JS9+d0MO5pHThDOkLar3sARGK8Jf3xLlE2Y4L4KC7
 5zZVbme83qfpJYD2ueBnuefcrfuSSQhYmL2hNz1bx033YVnw0UVoFroBKR3G5Q==
Message-ID: <31cb1345-a095-4afe-a2a8-3351be47459d@mailbox.org>
Date: Thu, 10 Dec 2026 08:48:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] configs: rcar-gen5: Enable env erase on the Ironhide
 Cortex-A U-Boot
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com>
 <20261026-clegoffic-env-flash-erase-v1-3-18777abd1bde@baylibre.com>
 <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
 <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 9444daf1b3c023efc1a
X-MBO-RS-META: 8oaenp5699uc39if3t1uhzmd7hqa739g
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 3:35 PM, Clément Le Goffic wrote:

Hello Clement,

> On 11/4/26 6:08 AM, Marek Vasut wrote:
>> On 10/26/26 3:41 PM, Clément Le Goffic wrote:
>>> Enable CONFIG_CMD_ERASEENV so that env erase drops the environment saved
>>> in the eMMC boot partition.
>>>
>>> Assisted-by: Claude:claude-opus-5-5
>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>> ---
>>>    configs/r8a78000_ironhide_defconfig | 1 +
>>>    1 file changed, 1 insertion(+)
>>>
>>> diff --git a/configs/r8a78000_ironhide_defconfig b/configs/r8a78000_ironhide_defconfig
>>> index 527d338a663a..bb11166092e1 100644
>>> --- a/configs/r8a78000_ironhide_defconfig
>>> +++ b/configs/r8a78000_ironhide_defconfig
>>> @@ -16,6 +16,7 @@ CONFIG_CLK_COMPOSITE_CCF=y
>>>    CONFIG_CLK_SCMI=y
>>>    CONFIG_CMD_CLK=y
>>>    CONFIG_CMD_ARMFFA=y
>>> +CONFIG_CMD_ERASEENV=y
>>>    CONFIG_CMD_MEMTEST=y
>>>    CONFIG_CMD_SCMI=y
>>>    CONFIG_CMD_UFS=y
>> This should be enabled in configs/renesas_rcar.config once , not for every board separately, that only leads to inconsistency.
> 
> I did that in v2 [1], but rcar3_salvator-x then fail to build in U-Boot CI with "u-boot.img exceeds file size limit" [2].

How much is the S-XS over limit with this ?

I suspect we might need to get RELR in first ?

> In v3, I will disable it in rcar3_salvator-x_defconfig only.
Please don't, consistency is important.
