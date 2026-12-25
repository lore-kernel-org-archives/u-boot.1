Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71310606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 13:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kOD9sUux;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAQjChBI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46BE2404FF;
	Fri, 25 Dec 2026 13:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XoNDeWLwQsvD; Fri, 25 Dec 2026 13:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9A86C406A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798205257;
	b=i8vyDHNrp/amDJ6lObc9dwJ25hLtmRuubNbN2zWtduTXoc1fFMy6mhwgmJkW9gWoUAB2
	 E/PJITbZ3v2yS9YDBRYIAX5lJS/8LN27KMF9sYWXg+Xjg+Sjso/cADXFiB4DQTfuU9Y2R
	 qDULg9iF4vg+eCOCPXzmazyRHqbog1nDJB5RyjD0BaoI0uf9XlY7WS5yjUkJnztZLtJLf
	 5SDQxiIPV1nQSBHh5CywPxtcfhww6kIYf0R+3CjRwwU2t4008Tqa5nLqeyt/R9pC/eaBQ
	 rwW3VlqPmFGPnF9JZSIgvLiVgYnfGJLXO9tzKJBBiuZd9tDMlBsSy8LwneJwtD/Bqfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798205257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qMEhNfKzsP66fHzgdmqjgTTIxHUFkxHthXR9hxYiQKE=;
	b=fdXmqizkP7pcQhCVc+NBvstIlb7l7dC9j4SLaOP7Zs3i1tzpwf2n++sxG0v+XCtsol8a
	 50EcZAu9ECIwEnZhZu6MEERzZa/B8k10hyqcvUt6RUXWnpUfUAakbdELFgJoEpEfovs+/
	 Sfi8W3qAwwk5Gbp22PcwaXogV0OQLvQjktr+NAPtnN6aq/hkcmTLTZ7cx0aO8rQ1NeijO
	 LyrlWjlJ3XN2/c8Inlohw+fztQ65zvOEAm4YA1K0RFJdGPjH9Ixv4/6DTU0w6PkIfpuiv
	 9e0GhQQN1/4u4iJgSbib/AwyS9oqPGWnoEL29NYgMzZAtdCbCCBV+bAmLuwsjBHQsWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAQjChBI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798205257;
	bh=qMEhNfKzsP66fHzgdmqjgTTIxHUFkxHthXR9hxYiQKE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kOD9sUux/4MRpzwcuud6wc8bGUCxz0GZORfFBSK8r4x9D7GCpQI4mHthzdUGueuWj
	 NkKVTKgwUNukdkmu1bJZEwHeu2QfLPSOpk4ycLgVQFBRJGkSVtLp0MqISe6fEWN4Fr
	 OoUoyPQCNRfnAnlpscOp5s77Xm6kJQ2PtcDczsVB4d171bugsknKEZ7Mfdtm/o/gWM
	 Mfb5HC8ieGMeYcW2RspJwHeyrtMBuTNQZM4qVmccd13QXesGFu3GjaxOs7Vdao0P1R
	 3f3fLIdG6KatY2brdptHfWacco6uMBThCo/e9ysJBpMdcVAimNuYh3B8RPqYz69JGb
	 91Kr/fynuMktw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A86C406A7;
	Fri, 25 Dec 2026 13:27:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C9DB266
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:27:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 22202406A7
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gyT0WEMK8ftj for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 13:27:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7B3CF404FF
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UAQjChBI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B3CF404FF
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:27:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B405601BF;
 Fri, 25 Dec 2026 13:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47EE1F000D9;
 Fri, 25 Dec 2026 13:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798205252;
 bh=qMEhNfKzsP66fHzgdmqjgTTIxHUFkxHthXR9hxYiQKE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=UAQjChBI/m6dyvAaPSPpPpNHOAI6fRXqlhcPgoIzaRiYeSgzIS2K+tXZHGi4AvSUc
 ey5qP8V6kxyxB2xyTI/B3zITEe/uAStzz57ychHW0Mwzv4kuTm3Wi4HXJYULjNAJPL
 qh1/9YT69oHEyJNmg6ROBaAuzUD9QqFqV5hpXM4+8Ct0E/BV+tgk0eqitjplvrysWC
 6+iYQ+eGrRltIJVfsl2cPg+nHZgydTxg7Qjx6Lcs9PX3ON7vuSksRX++BYqlRHMd14
 YoOiZAbHkg0oGh/ZNTZluN2hKe/ckKlkMgltm+dj+wTn5DbFGs6ejJXJQe3kqdXbcB
 SRhb+/26k2pPA==
Message-ID: <092615e1-f7fc-4795-9a81-991e23e056bf@kernel.org>
Date: Fri, 25 Dec 2026 15:27:26 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 05/13] mmc: atmel: remove duplicate depends on ARCH_AT91
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 ilias.apalodimas@linaro.org, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr
References: <20261224121002.254921-1-robert.marko@sartura.hr>
 <20261224121002.254921-6-robert.marko@sartura.hr>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261224121002.254921-6-robert.marko@sartura.hr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 14:08, Robert Marko wrote:
> Dependency on ARCH_AT91 is duplicated, so drop the extra one.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
Reviewed-by: Eugen Hristev <ehristev@kernel.org>
