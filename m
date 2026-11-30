Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DDF606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J8A+GEpT;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=FnCqIpgp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC06280BA6;
	Mon, 30 Nov 2026 06:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PA2TUZ7ErBBS; Mon, 30 Nov 2026 06:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20144808E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019020;
	b=OU7pqYaOJ8+i9kn+8Zov3yPLrSI3rUuZWropYqtWXInDcff7y4gFWODfvSw+EAgaIa2i
	 rReXT0MsbJuUHQShpK9rseqVHKpRL6/tX/o0MhOUUQwgtZk9L4vs9Qq36W9BH82FVjqNK
	 s9Wvqeb1iYm/NAYDtVD8V7TzemdSEznyOsJxnDXiRakkhmYcRVkQqhixVnHhmGzjHa4iY
	 YnxchaCuP9usE57oQ0/ZmJnvw/x7Yl3Z5Feeuk5U6LNSqYiu7Sh30K1ky8rJYBovMRQAF
	 v7QCt+rWqU7+ccMgmwk1D3qvOv+1G/yjazXiqN2V4NfJXmVfBv+S5rZypmqxYVwBUFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8CFlicYJtMSb85CrnegLM7qSPAiet+3YE0YqH9MuMAw=;
	b=qcoSy4ksNr3792Ep6AMo73qauOKr9PMr8FNFWgpATieaL0C4rEeVlgeoBsGlue/JRgtS
	 3kK46IILv2mQZnv2hbP4bEUJcKwoUXhoU6oca2tPDPak7LECAo/+3dGVLtkPsonzANQ9P
	 NqhCcgU1q+BqiE5UNn3/ca1KfvAVtI8HIf7awSfPbqusM/rzLZqxdglvURupiJ0CQGPww
	 l4MideBNB0elkuX4MQuVSMsNtYlnDDlPnRsbBN995mLtRj3mfH+jDqX0kNSTBvPYj/HwL
	 EQQTrHlsdF68WCTLEA46kVV+VDdV6kZQ/hgYjCcY6SQaaO1TGb6mkTyxcEcqC96YeBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019020;
	bh=8CFlicYJtMSb85CrnegLM7qSPAiet+3YE0YqH9MuMAw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J8A+GEpTtczEvmSw6fgJSbROqCzqJ138usdUOQseJVdSqz4B+QVzGzqp+65up3Kd+
	 LmiSKeVt7YGvCBqUdC5U6DWec9x5Ij9ThrqPedyfo6c7iob2gI+4GSVJO0oy81oN7h
	 iZUKOrR+vbSpphPLr7l5Kj05nshDM9voZq3NNNkurU4lFz+qx51lczBGsoBBvN8YME
	 ierOQd/Hwe39HZufLpLuaAk67QMtKwtkLBa0LQXJ1fIfepP5oz+IDH0iJoTBOpsW6I
	 bxKQWFFC5f2wH8Gnsye0LAOymAxivE2Z6rFhB/6yBndZVQETyO+chxePxppWr791tJ
	 eu+6JbyM+LJPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20144808E7;
	Mon, 30 Nov 2026 06:10:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A908D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34483605F1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0gSwxdtEXfPw for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 25671605E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=FnCqIpgp
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 25671605E8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 185A310CE33; Mon, 30 Nov 2026 07:10:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796019010;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=8CFlicYJtMSb85CrnegLM7qSPAiet+3YE0YqH9MuMAw=;
 b=FnCqIpgpFVMUka7OZkgS31NsH9C2gIBhdVAdcw4q6lNRNqP9Hn2k1/4JahfrSo4GCZDxn1
 cYT/GtPZJEmd4Cm+fm8pi7QoVkcA2bXJJe5/TyxV6UJhOimWQDZpdU15b26wRTR2dHsWfI
 iYLHKy/MflLluYZ/eOeNOjOWdQ5rdNn6N3BCLgiHQhBiLNWeinTOr08uxE1y59005SS1S+
 DolYttSfuG4OhVic93e8rUvgS2K/f6lSJVdOD3nygucwDv/Gw7BjgSQk0lD/khvigVbsBX
 vmym8fr5FpGnMl2SeBRtZqpRJizlquv6NxqONl1/xK4rFHv7niuFwI3etVd+iQ==
Message-ID: <3471703a-e51d-5c2b-4b85-832bd07ec697@nabladev.com>
Date: Mon, 30 Nov 2026 07:10:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] i2c: designware: report aborted reads and writes
Content-Language: en-US
To: "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, michael.drobot@garmin.com
References: <20261123094651.151952-1-terryzhou05@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261123094651.151952-1-terryzhou05@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Terry,

On 23.11.26 10:46, Terry Zhou (Synaptics) wrote:
> Writes to an unresponsive slave can raise TX_ABRT and leave the bus idle.
> The completion path only checks STOP_DET and bus activity, so an aborted
> write can incorrectly return success. Reads wait for data until a timeout
> instead of detecting the abort.
> 
> Detect TX_ABRT in the read/write loops and after the bus becomes idle.
> Clear the abort and return -EREMOTEIO.
> 
> Signed-off-by: Michael Drobot <michael.drobot@garmin.com>
> Signed-off-by: Terry Zhou (Synaptics) <terryzhou05@gmail.com>
> ---
> Testing:
> Validated using downstream Synaptics SDK U-Boot on SL2610 RDK:
> 
> Bus 0 ran at 100 kHz. Address 0x60 had no responding device; address
> 0x43 was used to verify access to a responding device after a failure.
> 
> Without the fix:
> - Reads from 0x60 reported -EREMOTEIO via the existing DM error mapping
>    after timing out.
> - Single-byte and 4096-byte writes to 0x60 incorrectly returned success
>    with shell status 0.
> 
> With the fix:
> - Reads (with and without an offset byte), single-byte writes and
>    4096-byte writes to 0x60 reported -EREMOTEIO with shell status 1.
> - Subsequent reads from 0x43 succeeded with shell status 0.
> 
> Each test case was repeated three times with consistent results.
> 
>   drivers/i2c/designware_i2c.c | 15 ++++++++++++++-
>   1 file changed, 14 insertions(+), 1 deletion(-)

Thanks!

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
