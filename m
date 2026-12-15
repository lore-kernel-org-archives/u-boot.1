Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22C5606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 11:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dNaVYwoY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qPZXYJAQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 850CC40AA6;
	Tue, 15 Dec 2026 11:41:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCcSK-o3Yg0r; Tue, 15 Dec 2026 11:41:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2E5F40A77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797334886;
	b=VKIMqhwDmKp1Ms1IGoja+IRQUNsm6St3NI6K0Tq1qqac1+trAMHKtCD9UgdyDrjndHSy
	 +puW3LWryNbWsFqLXVr8oYd1Ex4uY3tLdD92uikQuOqKtVQnb5vKXdjnNn0OcAicRfYgU
	 7pdJxvStYrS4LauM1Ye3grguQM8e+ET+p0mPoqM35JEuEXvB3yFkBnOhxPtw2CFwh+qRl
	 IGNl6OTFY21to6Lt2CQJcbsrrTkQnT1gzGsFQ8m+hKxMRsPvrhMpXym5N5+qF12IRAOvT
	 Di5tEdNuQgdteZz+Fq9lBVvQE9ILSFTOFmOSr4ci96U90cupgOm/euwtATjfXxc61Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797334886;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bgQ3rI6ltNJ0QphMEQ2AyRHnPJ/XbWGf4/w39C7AqfQ=;
	b=QmpG+F34h1jS2PD6hSBg9xEkszsaDbIygdYVlyZhVHRUzj8NeMo1sT+yl4eizXR8auZE
	 6dy5bCu5d4831Ky2bT4rwcRWKLaFZimBH+lZeh8MTuOvYHIjDsXq6e0240ziOYOEgFG7L
	 TzOkU6SMmBdp8/Lr9iTb51BUaYJ+jdRZ80JD6RozBu7nBKBCf7p7cbfyNduswK2NeuWJE
	 TqT7JofA7RGcMkuL4z7h5bk10DJFPD2gmH8GsWFrKdsPzvCiaZsVCAZO3Nkj18rmZjzGk
	 CNFMQ0pedgCNcL88U/wmqpUkmWU9gZAW/MlEOqu5+3uXDQuGvhXSG94BfoV1ePFOW5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797334886;
	bh=bgQ3rI6ltNJ0QphMEQ2AyRHnPJ/XbWGf4/w39C7AqfQ=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dNaVYwoYjxgzHPkmlCqWNaMKd9t80rBWq9UsziWbZTzRJ16L7UxCtNtQukM9tqTVR
	 NpeMbt1C/HtNVX1DX932txatQkmUzL1fxuM7emNSEkCDBHTspR7a7/fqzRmFiX1/uu
	 pIbUAE3C6bvFcXkVmbsRnQ9YzIJmfPSS5xxE+IyXunfZVzmcrlLxFt0y8O704o6BzX
	 zEegRVnpBmRMWe9cGwtANOtpQxOfFVeGeReJk9f6MuaK0RW8KrG/G1uNfK33muhn+u
	 aHL12E6POPcd+f6FeiphNA2oUepwOSjW2B8OmVfmlUCUWw+wpsPbYKMyErbHdms0l+
	 I07vAdq2mm7PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2E5F40A77;
	Tue, 15 Dec 2026 11:41:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8535125C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:41:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6AE9C403FD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cnZJh3WSvu9a for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 11:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A0C9440384
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::8b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::8b; helo=mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=qPZXYJAQ
Received: from mta0.migadu.com (out-139.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::8b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A0C9440384
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:41:21 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=pRlDCTE+2xft0KxSmsT+XKCELvE3v1c8wiqCPkDuUAc=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334879; v=1; x=1797939679;
 b=qPZXYJAQJawhkeKE1x4fnoZloOpC1C+PYSlXGbudc0lKzmfi9oZLoXvE11+6FGukCouFGYef
 eQwj192Tym3HJvBwvNKH3mlMcb2+ZdzfQ8uP3xWRmpCIFhwiNKugl4jV+/qT4zNjip2GURU3A2F
 iiiIErCMJnKaK/lsbmdjmUqc=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 8ba230fe011e2244;
 Tue, 15 Dec 2026 11:41:19 +0000
X-Mizu-Trace-ID: 8ba230fe011e2244
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 11:41:18 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Tom Rini <trini@konsulko.com>, Bradley Morgan <bradley.morgan@linux.dev>
CC: u-boot@lists.u-boot-project.org, Christophe Leroy <cleroy@kernel.org>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_powerpc=3A_bootm=3A_propagate?=
 =?US-ASCII?Q?_cmdline_and_bd=5Ft_allocation_failures?=
In-Reply-To: <179733478268.2102702.13331772798431313350.b4-ty@linux.dev>
References: <20261202193101.353433-1-bradley.morgan@linux.dev>
 <179733478268.2102702.13331772798431313350.b4-ty@linux.dev>
Message-ID: <FF03319B-FD4D-43F8-B47D-FCB0C230F39D@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15 December 2026 11:39:42 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>Applied to main at u-boot-ppc, Thanks!

main because it's a gnarlyish bug, ill see if anyone else sends patches in
the coming days, if not, I'll send PR :D

>
>[1/1] powerpc: bootm: propagate cmdline and bd_t allocation failures
>      https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/commit/f07e122cec990184f15ef9dd239785f338283032
>
>---
>Thanks!
>
>

--- Thanks!
