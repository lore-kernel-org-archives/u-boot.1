Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49692606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b+TwrEmW;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bXaJ2eJf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2236A40B45;
	Thu, 10 Dec 2026 08:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 27R8_51Q4TZl; Thu, 10 Dec 2026 08:17:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CE4940B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890668;
	b=WS7Vl0mLmS++bexycSS6ohnd0gPSt2m3TanIa6Vr4/uRfD64F4Cm7bDPkfzkCwxxPwAY
	 yh30SvDOM0U8gHSO4Uy5w1EzS6+eSr9C0If58M6DpLc16NbQiMj1cxYoWD8mtfuW6KsAs
	 8EsioWEmOg4yJ7/+bLsLNhTIOp8pQFM26mlKLnL8br1BwRR4fu/CtPkAiL6f4ioFpmIPx
	 nCImm8KfoDpxusZjWeO289V48a4L6aNiq7iQgPSX4Tjxe/OK0Okt0QObSIzEireTcEGj5
	 JWT/pIfJNgM8JA9IrFVpDE15LTrc3oZaP2vWzSea1rv2Ka5ekbM4CXUIl3zQgyvWxcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x3ny4nDck8Q3NwTSrwkbuaKxv1ERz7sAZWeLxnCVIcQ=;
	b=ManVyswpTl0H5SfRddbCi0a2h4U0H4bOFAfTLCSQEGSQlvFxD2HoPLgD+7fVV+uzpqX3
	 hZA4fHC4dvFmqj0HURHbFO8Ows8Co0izX0bRuoolZDuAbumzmZE/7YsxCxjK/UJDU1nJV
	 PVmxQouOeXpncMwPRsxZIgUbYzGD26sAJ8izUcH/KaibRM1vt+F/T7k2T7N8tHAkYNW/w
	 GKIlYUTGygzWEhdgtla6dxeYBDaiose4Hx2PvLZBCDSvHxfynlHieBnQ3kIoiV4lL4QTt
	 g8t/MUgrEZQJYaDsG5arIxaZwLYRgCCNrBskYPbhLjrNnBSMzDggNt6ltozjM1qAcTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796890668;
	bh=x3ny4nDck8Q3NwTSrwkbuaKxv1ERz7sAZWeLxnCVIcQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b+TwrEmWvPPY7Tia5cEAxlGDW0TJHa83UU+EaNNwfWiBHDbc+X85oi77OQ7TlSt3D
	 v0ZQct1QkZsbnd+YSaN8R3dzeWsPoCtBGqn0z7cJWmB5TDzwFtW7R9gYCdj2GNj7QV
	 ZzOCWBcszh5QFr8jMhbKIYMAevXLPYEw84L9qTfDUVtPhPZluWXM8OewnnhygYn4oS
	 0H2BOchP8AptRUWWra63h+S+9rOHTqmKoTBKzgbuUfwv4S/L0wPlLSaVpizER0LqwE
	 EyrpbdYX5lB3GxQYkNAC4yt6LD3L6vy3Yk4P0cE5ywJkNkyhpiTsIDyyjFHlTIyjvD
	 jZtF51wbc/Ixw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CE4940B38;
	Thu, 10 Dec 2026 08:17:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D6D847A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3EE9F40384
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BBm6MeSiiW5X for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0724140071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::103"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::103; helo=mout-p-103.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=bXaJ2eJf
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0724140071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:45 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jlQYd6sDZzKn2f;
 Thu, 10 Dec 2026 09:17:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796890661;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=x3ny4nDck8Q3NwTSrwkbuaKxv1ERz7sAZWeLxnCVIcQ=;
 b=bXaJ2eJf3jku0ZnNQwDxSlBbZzS1NkCceVfCi9AXLNDmQfWMXUsruGcuQiidYZkKeLttkN
 JJMr8WXB4A/SMyfPhnnkTgR5PXswV6ULJpKe5KkDwnDt5h2XoQbbgiYJN/uoe/725TCJmB
 AMb9K6nQXdvJB0+SX08GYtbb2Dxoh1XOZLLvwO6uMEFwn6Js18h+Q9IsBzMbAdX5SS/w+E
 7GF9mp6EPv7zLFF+0I9gt5g5sjanx5ZthIHGct2LcG/+x7Bg4yWjkAyMHJX50CwRIrr0Xb
 Mq7fEAKYKnrReHerk4PmN7nZsHHzuvT8hmLIfvDvJhU8JUeNNUX+0S3oV7a0Qg==
Message-ID: <f108ac0c-4daa-4418-a6a2-66f523ab4030@mailbox.org>
Date: Thu, 10 Dec 2026 08:51:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] MAINTAINERS: stratix10-socdk: add myself as maintainer
To: alif.zakuan.yuslaimi@altera.com,
 U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>
References: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
 <20261208061343.27725-2-alif.zakuan.yuslaimi@altera.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261208061343.27725-2-alif.zakuan.yuslaimi@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 6a00b1e4bd75cbaf796
X-MBO-RS-META: yqbcw6j3rrff3nibta4rs48kgns93u4u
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

On 12/8/26 7:13 AM, alif.zakuan.yuslaimi@altera.com wrote:
> From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
> 
> Add myself as a maintainer for the Stratix 10 SoCDK board.
> 
> Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
> ---
>   board/altera/stratix10-socdk/MAINTAINERS | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/board/altera/stratix10-socdk/MAINTAINERS b/board/altera/stratix10-socdk/MAINTAINERS
> index 6733eb4f388..165fff7cdd8 100644
> --- a/board/altera/stratix10-socdk/MAINTAINERS
> +++ b/board/altera/stratix10-socdk/MAINTAINERS
> @@ -1,6 +1,7 @@
>   SOCFPGA BOARD
>   M:	Chin-Liang See <chin.liang.see@intel.com>
>   M:	Dinh Nguyen <dinguyen@kernel.org>
> +M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Keep the list sorted
