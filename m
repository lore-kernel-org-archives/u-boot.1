Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73112606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dCFssrGN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3E2QYOh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4545280DFF;
	Fri, 11 Dec 2026 11:59:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ob6neqCQdi-X; Fri, 11 Dec 2026 11:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A9A781022
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990358;
	b=Ko4RAyPWJ+ttfefHR4PZtgMc2j9MhmNk5FJK8jXrGb9kk8pxWzls2CkdTMNqvDrQiJrf
	 91zI/xzQxXuyWvBBr/MDM21Hi5c+vxNYjnQVvhW6Po+551kGhjBkYbkcj2638b12Xjrth
	 VZOSME6UE8BXMDE3e2td6P6aZmX2Ev6opDgaBxPOejmAALgSaZRRTQPwO+bDLO7qPfbpw
	 /GaS+qr+83Y6lN7TaQqPmuU08Xmyiha2OzLzxkrXe5oxFjxXuIaoRLn8ozgjviJ8YapUJ
	 xRgcQH/O/5XSm5K8bcS9qWlfxcX0y4oORAUN1A4/96Yyj84CjUVtaE7EARZ1JHlBgFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RXNMzlF8e+Sgig9XE0UHjwKNhFgCQxxws8h+fP8xe20=;
	b=HtqK3/noR+QBGvVY9dFWjrlT44ndlT81eWao6Iw7owJrzkaAv7Vwm7S468NT9QfvYWR+
	 JH7B0tLxbmF2K2IpvyU8WX2LqMe2+Zdg4xVm32RtBUaxAswm6If/Y1BLozqKl135x9XCN
	 7dFbkZBsKTJjFIoB2ymQ6fVYOK89WzA//bznlBxByzu/ETgvvNN5YJ2YNIBLZC8xmxaaV
	 uxSCagZvw5s1+IoFardigKJDZLl7r75qTLzhhtAAxlPws6jRmljUnIrT4+x/unc+Na7DB
	 /ZiyBOVncxGBz3wv/wKxuvdK00HqqsrSm9ndkP421iNc86W8jNPhu+SPPM+a/1pj3AQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796990358;
	bh=RXNMzlF8e+Sgig9XE0UHjwKNhFgCQxxws8h+fP8xe20=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dCFssrGN0tb1vVnAAY2tY+0P3DYcixLxG9amMA/Cdqjv4KleJFNT1kkY6YevDj+Ai
	 ID1qcUX85umksucOdjzzuiVs25fGA3nY1GKoeY5aQHF+jLZj25T6TPXtoiU2u/G/IE
	 zh4jAk4AaDMpq8NzKC0YRTk5lC0Xvw/1k6ookRGkaHWtHsWwQYZg2DZD1tbHDmZ/Af
	 40sW7/gVc9SXxbKBxcnaQ9KpYsCHW0Wo4UtmQM7TlmM9z+qcwQVnB1+UluIBr3u7oH
	 kyM8I2mghOFsnnvHhSIgJMt0ojtM4+Nco2gxJZ/BBgXbnWmM6a/zb4gE7c4TPytoBB
	 8kSPiqA7b6SxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A9A781022;
	Fri, 11 Dec 2026 11:59:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37A18426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:59:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3478F40150
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id feQNiz_0hy-f for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:59:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6B8F7400CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=X3E2QYOh
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B8F7400CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:59:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8DB7243866;
 Fri, 11 Dec 2026 11:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A461F0092B;
 Fri, 11 Dec 2026 11:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796990355;
 bh=RXNMzlF8e+Sgig9XE0UHjwKNhFgCQxxws8h+fP8xe20=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=X3E2QYOhfVKXMZpS3LZdfV1kQGmQSEd+81JjqKShVVykZ0MGsvk52HSUCtY2DavZ6
 qOahNBVWaaxzZ9G4z3qGAUEiiiXjKCMCm4p3g9pCqovh6C6D4dg4Np3M8eWmXkzvDD
 Tdi+aTHePpFuIPILxgEgZfrJBVn8Ap2vmMueMjpBYzmRb/DgpDoD8BTjK1F96ra9rq
 yYEI829Y4qh2m/zLY8DBfoLVyfXw+lJ7ergR9SiWUb8Oq+I0I8Pzo4YJfdvk5OXA0t
 v1lkGds5TQe/Kh+L4YLMMZaDpoB3J7GJlhA0tVG1a/R4m4VOqmvWv3kYTB1BfId9E+
 UUFG6DEvkIkOA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Thierry Reding <treding@nvidia.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261210151926.134574-1-clamor95@gmail.com>
References: <20261210151926.134574-1-clamor95@gmail.com>
Subject: Re: [PATCH v3] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
Message-Id: <179699035309.500003.7749462360673605590.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:59:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 10 Dec 2026 17:19:25 +0200, Svyatoslav Ryhel wrote:
> This allows boards to intercept fastboot flash/erase and modify/change
> behavior according to board specifics like AES encryption or RSA signing.
> Add board_fastboot_get_part_info to provide info as fastboot tool queries
> during flash/erase.

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu-next)

[1/1] fastboot: Add board_fastboot_flash/erase/get_part_info hooks
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/3dc28e7cddf52bc972d12c8d3a484395e63ec4c7

--
Mattijs
