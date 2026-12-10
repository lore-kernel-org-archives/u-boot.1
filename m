Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3228606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R6tlLIG0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDtB/dDo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8510A60B01;
	Thu, 10 Dec 2026 16:06:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mdduhSYvhTh9; Thu, 10 Dec 2026 16:06:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A3A560AB4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918770;
	b=VrVy0kzrRsLnz30u7eprxgXEeDk+pKZIkRo78WNLu8ok2AZpDyIJWNaAq2ERnwGMdB0H
	 U/iIb+VaSneI2V9tEWSxd0SDeaxZDMyqBqsrSJpMkcNlQ/onpkhMbtHzVgAEp+GvywwIA
	 nfDh0Zb46LuzK6i8sfwN4SlEpSDKUCe5GB6TqTx1+mslEDkCpxn3WqLrZVvqpZFRUWcs8
	 FSSR6EcYTOChucyMmwtCf9Q9j9iAEfqdMKJlX4xKtz6lcpL7LP34HKzCeXl6f85n6GerV
	 hL/yl/CWY4ycelTfCTtE9GVrHr515KnkmF8YBXLxPpHT5xWTxytb1Xj7uLjdo2KLtgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0y/nhS2Fv78ctJfk3vqNvcfTMedrtopg2yEO/5S7lTI=;
	b=Yd2ZCLc4oNThrq+AktUfXR3xbd1gIabmRw3MVA8Pjybul51oaK/Zyu4EAVCHlCRO5NBZ
	 W8FcXjRCuX7NhiiLHPqFPS6xdX0hnDiejT8zaeTSZVZeM77PufyP5Un+KJ8cgYGS8qLom
	 XPFA3fMnvkSeJzgXrtDSl4v6mGrr0ZwkGRCZ0A+hUdbfqXBoRHQvDEEwEML4lZxHZjGb4
	 b9H1Yg7xhAiGchfCF36D/SFT3sZQNVhiFws3TMjTfAkUAv4L1dvSplpizdaNCnLic3MSy
	 42DvrvXscVo3vEOwm0i2UosviKo4BFugv9rwvJHzBdTyelgkoPlVjEj3wkJr2K6zijw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796918770;
	bh=0y/nhS2Fv78ctJfk3vqNvcfTMedrtopg2yEO/5S7lTI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R6tlLIG0jpRKpBQNAJGIGy/67nxXo08bq/Scbd0Xt/jMfzELrrqHsAucveTBEXH2X
	 kwQFaY50FOyfpb4MmLXSZuKR0o7AYiIi/1stNPsihEDdUAGV8fnFSv//MsE/CQwoGM
	 9xYnMJXPQ3szCKhJ20uA2Qgb/q0fl806ypTJsSZwMXg9SZPE8nQriHdJkooEoFF17N
	 YUusC4l90oZ0TaBbrVsCRXpIFjS2cp3eyFZ7od8WQtgDW20PTCbMs8VQ22cWtQ17ZS
	 1D8ZQVun4OPbZzoTmWcYGfQEZ1e5KdSXTDS6ZD475R+V3A2rpQnr78QrZf1lBYa6u+
	 LltdwCq/v5HNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A3A560AB4;
	Thu, 10 Dec 2026 16:06:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B46B0372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:06:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A3CF400D0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGUI1ZevzXPg for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 88B85400BE
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GDtB/dDo
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 88B85400BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:06:06 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 4B9BF847DF; Thu, 10 Dec 2026 17:06:03 +0100 (CET)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id ED5F683108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 17:05:55 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=mkorpershoek@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1DA2D4239F;
 Thu, 10 Dec 2026 16:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808811F00A04;
 Thu, 10 Dec 2026 16:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796918754;
 bh=0y/nhS2Fv78ctJfk3vqNvcfTMedrtopg2yEO/5S7lTI=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=GDtB/dDoLQz+oypFPvWX+Sb0jWHqbJChp0/fHQY2ijx47DNL9/U45TWrK33D1CRA/
 ms5I6dbrdYTRuZSTzfEVU2AQryc08P8N1C/dHBVW9hOMm5Z3F3vZ+C+HmqscxXp3uG
 YHAlC50Ebb6U0++ZtOdiyGrqG6hr8LU7bFARBk4/Q7zm19RHCUBcUhCuMzUbdOzJvQ
 mIEts12380afjHs/Te90ejaLJEtx2Fo40BE9fA130HfLLB65FL5im3JadRfgrwkT3l
 kbCZig35TcBi61Oi1uS2ypzvrNHkqEjA2Q5SR5jF687kYVbYvQRn7NB4rcSAd2qrHl
 5okVZogWjrdxA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Svyatoslav Ryhel
 <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas =?utf-8?Q?Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, Ion Agorria
 <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>, Guillaume La Roque
 <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: Re: [PATCH v3] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
In-Reply-To: <20261210151926.134574-1-clamor95@gmail.com>
References: <20261210151926.134574-1-clamor95@gmail.com>
Date: Thu, 10 Dec 2026 17:05:51 +0100
Message-ID: <xhkdbik11nmsg.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_FAIL,SPF_HELO_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Svyatoslav.

On Thu, Dec 10, 2026 at 17:19, Svyatoslav Ryhel <clamor95@gmail.com> wrote:

> From: Ion Agorria <ion@agorria.com>
>
> This allows boards to intercept fastboot flash/erase and modify/change
> behavior according to board specifics like AES encryption or RSA signing.
> Add board_fastboot_get_part_info to provide info as fastboot tool queries
> during flash/erase.
>
> Signed-off-by: Ion Agorria <ion@agorria.com>
> Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
> Changes in v2:
> - rebased on uboot/next
> - switched returns to -ENOTSUPP (asked by Mattijs Korpershoek)
> - added more documentation and function descriptions
>
> Changes in v3:
> - removed FASTBOOT_FLASH config checks
> - added info about "userdata" and "metadata" skips
> - added __maybe_unused attributes
> - all tegra related patches dropped (picked via Tegra tree)

I'm really sorry, I just noticed that checkpatch.pl warns about
ENOTSUPP. We should use EOPNOTSUPP instead.

I can do the change when applying if that works for you.

Regards
Mattijs


