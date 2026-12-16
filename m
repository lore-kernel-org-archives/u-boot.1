Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AC5606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 17:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0V/pt9Lt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uWjSX2w7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9D7840EF2;
	Wed, 16 Dec 2026 17:29:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a6MfSMkHKztX; Wed, 16 Dec 2026 17:29:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DD5C40E51
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797442147;
	b=ixJmsciH18KG5tHSzF5pxagTy5oSX6T8uGkD3pzjlwRRfq+dHm1HcF74Ii1jWZCbDPKn
	 x2DLfuSF0RQhW2g7dnnqZqzSq7+LshlUUOPdty6s4+8rIMyf8epNymwa286mmspZ6L7nO
	 4DF3xeNuS7saBszJHVfTGb1690XMUjbmQ5adNngfWY6iXBuz3HKFzwtcyeEZtGf8ADFc/
	 EnARrxp344anwR/d65fGCsHnKC/a3PRp1Yt4U6yKl7F07GEUlaqHsH4unO6GTzAhIzOJg
	 70Xq3TJ6kYc3RHsO1FaqCWiUcF982dQq8jGg9qltlWRkcNMyM/M7GX+DA4Dztk/PStg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797442147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=r4KTq8OilXK0CJ8K07wa6ZIeGKn6ZYG/EIEnBEGdbHo=;
	b=EvHBoMfKR9Y0RUPgoJ1yUkSQYcebeQgLO+iMUdJpA/ttgIOLQQvzcAHR7/P/Iooe5del
	 wYKMeGL7Gf1dJhDp7q4oddlLZnXZiBH4o0szA1NcQ12jtP4JfLNWAXLMh+EYYh5qty7W4
	 XQn/TABlFMybeGIbnpwVECQaTBDBnUtS4zZnjltuYHC7q/hUOYg8/SzAPzPlGHN8+j6MN
	 aXOi+06x6OKwWOtB00vImOFYJ+3F4O+ExuSZghGMaQruOosDVhf+U5RLSzL2Fcn4mXI9D
	 /XV1eSb+/wIgB190VCRjbalBe1T59LxP9BHsjJqv3RHuXxEcaVTyikDOiSRkz/hDMLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797442147;
	bh=r4KTq8OilXK0CJ8K07wa6ZIeGKn6ZYG/EIEnBEGdbHo=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0V/pt9LtDN2M6q5lUqbHnBgS5ahX6GA6dbEe8RcsMRwkUnZl2vHTZGefYkc5+NCBO
	 sdxjC2NQPWSDn1P8BJeSVibWM0zJUc3Iimxb5AWnt7J+JMQ+OONi5gs0uxieKt3c+K
	 sKpjNZp8lEZOVcubX1Gav1WxMNcGJxmv1PIX1r3ogH8xPH43Qo9WVgYEvcbHxMNA6x
	 UJGpxJEHZj6896mYyToCWMboe/LfsHTDD6eQ7zKuCKr89n/kA5fsnHgunC4YucfpJB
	 u6PEdWn40B9jTBLqsdwdojOADS8QNDZ3VzGNbIKHmvCphCKJIGJLxLQx7Boizze57P
	 /yPqouG8VwnHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DD5C40E51;
	Wed, 16 Dec 2026 17:29:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90FD22FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 17:29:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 755EE81EC4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 17:29:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cli5xXM3noQo for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 17:29:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 281D681EC1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::b0"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::b0; helo=mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=uWjSX2w7
Received: from mta0.migadu.com (out-176.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::b0])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 281D681EC1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 17:28:59 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=r4KTq8OilXK0CJ8K07wa6ZIeGKn6ZYG/EIEnBEGdbHo=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797442137; v=1; x=1798046937;
 b=uWjSX2w7SsG1ilHqSONO1u/4OgXbuQOrI4cSF4MyU9EtR2qdH+XRP/S4QtERqmCAWdPfLF89
 D9G0/KTuOqWLEJ4MU6AxJ5UjGaBwGVcdIaOlWF9Wz/iicaTJsZy+VlEuuj/WufYdixMKyEo5+Ff
 /4DWk13zySNCpfkKiF+KVrEw=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id cdf546967721887a;
 Wed, 16 Dec 2026 17:28:57 +0000
X-Mizu-Trace-ID: cdf546967721887a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 17:28:57 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Heiko Schocher <hs@nabladev.com>
CC: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 =?ISO-8859-1?Q?Marek_Beh=FAn?= <kabel@kernel.org>,
 =?ISO-8859-1?Q?Marek_Moj=EDk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v4 00/13] powerpc: Enable LTO on mpc85xx
In-Reply-To: <20261216160559.79791-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <4b562e9c-d296-7eac-fc38-1cdc8f401d97@nabladev.com>
 <20261216160559.79791-1-pepe.schlehofer@gmail.com>
Message-ID: <407F9E09-D506-46E8-8089-1CF73A2D6350@linux.dev>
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16 December 2026 16:05:59 GMT, Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>Hello Heiko,
>
>On 16.12.26 10:29, Heiko Schocher wrote:
>> Thanks for that series... may I ask if you have any numbers
>> how the binary size changes because of this series?
>
>Thanks for the reviews. The series enables LTO only for the two
>Turris 1.x configs. With Debian's GCC 14.2, patch 9 alone shrinks
>u-boot-nodtb.bin of the NOR build by 55376 bytes (7.4%). In the SD card
>build, it shrinks u-boot.bin by 62088 bytes (5.9%) and the SPL by 14852
>bytes (17.9%). The numbers in the cover letter are for the whole series,
>which also adds BCH ECC and, on NOR, adds ubi and drops NVMe and SCSI.
>
>The other PowerPC images change by -48 to +16 bytes of text.
>Separately, with CONFIG_LTO=y forced on for the other 54 mpc85xx
>defconfigs, text and data shrink by 4.7 to 8.1% in U-Boot proper, 10 to
>23% in the SPL and about 20% in the TPL.

One of you two up to review patch 13 before I have a kick at it (and
knowing me probably merge)

>
>Josef
>

--- Thanks!
