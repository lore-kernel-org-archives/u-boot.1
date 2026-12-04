Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C6A606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EOP6AL2L;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HwUYViHm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3377D6ECC1;
	Fri,  4 Dec 2026 14:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 47ZsoGnhYHfr; Fri,  4 Dec 2026 14:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 640686F295
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394706;
	b=HahTs/R5Iqfub5XdpbEN4rEUZHbKAplZ/1y7cgExuRcvQbgEYRu3ClQQJ9C+Fs+4ojhx
	 fw3CtsmcvA655NH+CzCWBsDvlQglM73c2l+iK37GxYCS1n7zm2RB9S1gD1wiQtzauQIh0
	 m502STO+DL5ZC8e3HgiZWbSTIWSUkNqvhxV0aMZyvWugUF+F0uncDfJFt+KiPe7Mb1HUh
	 n0sm5Ukih3iEyRPR3m7vG/awoZXL5zXvVyq3NecWUnmiEZFt/ZIlWlyN/uNgzIvgy7bdv
	 MCgCI+vIvLU2UFF5Lh+tJmwFuWz0US6VhqZ2l2fHenbZ6eqPVjBfzhuQki/T7JS0MLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Ve3mOZsmTEm+Jv4S0g91EC7qIZbJF7k136a+FPnk0XY=;
	b=QajfEZ51hvmxsNuWd3kiw52YOE5JmQsmY4Tly1Lpt2S46mStAFlZs1PJzHz+ZsE/4JQM
	 C0wXRRw9nZpcxP+PSFj6u5P7F/3E1UNIEE7+2kZ/ybHtZUpAnctYicAO6fXFwcc17m7+I
	 UGNodRaL4pJHuuYJHCDvEo29vj0CNJ09/J5DfVuZFZKlAQNIOQmHmqpj98Hrcdt0PRYkx
	 pt5w+7f+MPzP0ifBDimEmiGaaV/B1UdLLmLx7hsEw+I1Xky/04dWFVL9BSWWSw65Pn4j1
	 keWdHn4C7w7xurILtJ7OSZtmci547GRTsnIJOyCITsN1ZQg/08gce9F9fbDrxDzTwlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394706;
	bh=Ve3mOZsmTEm+Jv4S0g91EC7qIZbJF7k136a+FPnk0XY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EOP6AL2L1FUXyeEd7pl5sLsjFkn1fviIPSeXx/DnD0ItcM2IcU0kqlrCVYnP6OXC3
	 I9UaPW3lEWHJR6CMyVF9CtDLa/a9rTmnW27tCFOvbyM/xy54Fvp3toStfVm42gchs+
	 rZ5fwU7D41dblu0+nUo6MEnXOSltLEnLRasSzkjkRE0NuMs925wdW8G7Iny51r8FZ7
	 7f+NnlinD3mAUaciOp5T/73P/jZoPm9rCEI8Xoels5Pl9+J329efftIJH+ZCYkTwaE
	 VM3uGBhKKezGuSunU4uwVMK1FzktsuLQGHZOmmXyAS6kGdEyybqO2GgJ8C7eGCkKJw
	 MFRllSYwJvD4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 640686F295;
	Fri,  4 Dec 2026 14:31:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 64DD7932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 568ED86028
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hzLEAjt9HAWa for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6522A846AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HwUYViHm
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6522A846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so601079f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394693; x=1796999493;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ve3mOZsmTEm+Jv4S0g91EC7qIZbJF7k136a+FPnk0XY=;
 b=HwUYViHmSqtdaz4utx3HQInggcVt5XmvFzB2x4/1uDu1Z2g4IpLpNAPRJVjRZONcyS
 UaYmYTO1uNDLQErt/nlAjbTZCBaeiRYre9oSO/DecDyN02xTxnxZ6JAodJIya0WNNTWe
 N+3yTruhVDVN6HWiYWJu4xuiNjdeD6qPuL/OrTv/I8z2SZiwe3kLYDhVJSSUAgbtaxGf
 vAgIf7OrbmAA37+G6/xuRzyOkeMLA6nlelXYIlQ8pUOUCzq94kgq1nWFreXH+2lqkqvY
 BQP7eq/cjEgwCpCkfJj5M5bakfzqt5vVQ6yMg1NKbn1W5fgC6kdW3JYQpIf/X7oCT56A
 qHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394693; x=1796999493;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ve3mOZsmTEm+Jv4S0g91EC7qIZbJF7k136a+FPnk0XY=;
 b=sGqd3URxs3cMUW4gl1Ab62sOtXuHF5VKTt2wRulYHaHIoMsK6G7yuDDxd56QETo82N
 U1+O4tkJxMeb2lTTZVtgGpNHPF6S/TnHxAvgMXlIG+uDlipbw8fU45QGoBBL2wiw9byk
 oDXnzuZ2ccu/iif2GsUAvIVvTF1bch8/TZXVv6GxQEjXf2cczK97mys7N5fDs6sAYq1D
 ziN2qSa5RphM71kj3E7hU80xe++wuQIt7TcGVC8PpzS4pDzeqSB1PJquYuo+LVevtYFJ
 DrxgJ6F57JqfFq+YRSxdT/UEw+m9QirPLXVBZzN+KdMEtn4WX0W9/HhHYrB4j1Q/9BHq
 sERw==
X-Forwarded-Encrypted: i=1;
 AL+hErGYJYmOPKrR3GC5aFtkRPDNyjFAPfPiGhX8tVVEAYEqp3x3GIBg+nqDdIbFzDxlxTgn4OxXlqc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE4l4kI7Qxvn8291R8j3EaAUWQVGzeGiD5aKYLP/iOzX1J3xhhv
 +pR7wCVxMeoFrROSQiw9LQBxkVWR4cQJD9bBVHasu+wriByTa6cs4MsgexhL6OcYu2k=
X-Gm-Gg: AZFdTZfnIHNaUDTBuP8sj7FlhMT73UxHrpB2Xgf7cVlVdvLitQKaPZk7hkNvkgCXuBH
 /bDlw0jMoiov3v7LR9P0iUwsTjZLrf86fsDRuTaV443FswOGP1kUcAuNWpY7oaSlOwUbBLL3j0v
 l8wFYLxTrmM6Uwzoh6ZwH4iotvuxfSUSNDurS16uc8KldAVPFXh3f09iTQJ9J3jzgy/5hhEqMLS
 4JR64OlhCYgQrIsTf3sBtneOZkSuaFo/EdAZIkC+foG8lx8hEX4S14+zZCELcZnroadE7J6BXzK
 1m9PTxAHiqldHNFAEWy7KwoAXK2iNJDaYfzjE5F26GRz4L9AhWQWcwSgcdNq5VRrNgMNz+u92RU
 CpiWw66TGjdjlByjlyS43U2BCnzyEYc6ptmKbtpyQnYObaIqxF4812rFV0NurY3KoSorDX3o8qu
 asrmPaYwj86xZ84+ILTaKci7xzwg316LR6PesqI3A6lC1B2Rcmthsn3mlmissJvSQ0eE+swUXB/
 NhlczFMlCAEaI4KA7HSVoxZW99tzcmIYX/i5yxGHGplyOV9oi5gao5NxT5mhbvma6gjWEkCvUeM
 UsHb+dXptC+J64Br7X5emdPXLT3xGssCsopKYD7lDcAUgxtQd0g=
X-Received: by 2002:a05:6000:4616:b0:4a7:e4c7:2775 with SMTP id
 ffacd0b85a97d-4d1ea1d5ca1mr4139728f8f.45.1796394692624; 
 Fri, 04 Dec 2026 06:31:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 09/11] net: lwip: add UDP Fastboot server
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-9-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-9-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467891.4144025.14546308470948211662.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=3559;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JrXsWWO48qsjxcJ2TNnMx2djDAo6V7JB/UJJMsuUqYs=;
 b=7buJTDVkKrkyxoC2rh5xic0sQPs155hJIxSK8OIVBuSOv4nLLpPu1bTDtx3lfPgp5coN2T4lW
 9B1kWTtCIKtCKuq4hUvawxU6C3MFM/XgF2l/qCmme5DiNdK7LrxHgEq
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Add the lwIP UDP transport for the shared Fastboot protocol engine.
> Enable the UDP Fastboot command with either network stack. Configure
> IPv6 when the listener starts, so a host can connect without first
> running another IPv6 command. IPv4 can serve requests while duplicate
> address detection runs and remains available if IPv6 setup fails.
> 
> Mark replies as non-queueable while resolving a neighbor. Boot and
> continue can stop networking after a successful send; if the reply
> was not sent, the protocol engine keeps it available for
> retransmission instead.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  MAINTAINERS                |   2 +
>  cmd/fastboot.c             |   8 +--
>  drivers/fastboot/Kconfig   |   4 +-
>  include/net/fastboot_udp.h |   7 +++
>  net/Makefile               |   3 +-
>  net/lwip/Makefile          |   1 +
>  net/lwip/fastboot-lwip.h   |  21 ++++++++
>  net/lwip/fastboot_udp.c    | 120 +++++++++++++++++++++++++++++++++++++++++++++
>  8 files changed, 161 insertions(+), 5 deletions(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e987fca5c5db..7ee38bb9a307 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1046,6 +1046,8 @@ F:	drivers/usb/gadget/f_fastboot.c
>  F:	net/fastboot-udp-common.c
>  F:	net/fastboot_tcp.c
>  F:	net/fastboot_udp.c
> +F:	net/lwip/fastboot-lwip.h
> +F:	net/lwip/fastboot_udp.c
>  F:	test/dm/fastboot.c
>  F:	test/dm/fastboot_udp.c
>  
> diff --git a/cmd/fastboot.c b/cmd/fastboot.c
> index 795c3138cbb3..baa73d9ee4c7 100644
> --- a/cmd/fastboot.c
> +++ b/cmd/fastboot.c
> @@ -10,11 +10,11 @@
>  #include <env.h>
>  #include <fastboot.h>
>  #include <net.h>
> +#include <net/fastboot_udp.h>
>  #include <vsprintf.h>
>  #include <linux/printk.h>
>  #include <linux/stringify.h>
>  
> -#if CONFIG_IS_ENABLED(NET_LEGACY)
>  static int do_fastboot_udp(int argc, char *const argv[],
>  			   uintptr_t buf_addr, size_t buf_size)
>  {
> @@ -26,7 +26,8 @@ static int do_fastboot_udp(int argc, char *const argv[],
>  	}
>  
>  	fastboot_init((void *)buf_addr, buf_size);
> -	err = net_loop(FASTBOOT_UDP);
> +	err = CONFIG_IS_ENABLED(NET_LEGACY, (net_loop(FASTBOOT_UDP)),
> +			       (fastboot_udp_run()));
>  
>  	if (err < 0) {
>  		printf("fastboot udp error: %d\n", err);
> @@ -36,6 +37,7 @@ static int do_fastboot_udp(int argc, char *const argv[],
>  	return CMD_RET_SUCCESS;
>  }
>  
> +#if CONFIG_IS_ENABLED(NET_LEGACY)
>  static int do_fastboot_tcp(int argc, char *const argv[],
>  			   uintptr_t buf_addr, size_t buf_size)
>  {
> @@ -128,9 +130,9 @@ NXTARG:
>  		return CMD_RET_USAGE;
>  	}
>  
> -#if CONFIG_IS_ENABLED(NET_LEGACY)
>  	if (!strcmp(argv[1], "udp"))
>  		return do_fastboot_udp(argc, argv, buf_addr, buf_size);
> +#if CONFIG_IS_ENABLED(NET_LEGACY)
>  	if (!strcmp(argv[1], "tcp"))
>  		return do_fastboot_tcp(argc, argv, buf_addr, buf_size);
>  #endif
> diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
> index b56cd4fafb3a..3c3aabe26f5a 100644
> --- a/drivers/fastboot/Kconfig
> +++ b/drivers/fastboot/Kconfig
> @@ -28,7 +28,9 @@ config USB_FUNCTION_FASTBOOT
>  	  This enables the USB part of the fastboot gadget.
>  
>  config UDP_FUNCTION_FASTBOOT
> -	depends on NET_LEGACY
> +	depends on NET
> +	select PROT_UDP if NET_LEGACY
Why PROT_UDP is needed now , it was not before and if i'm not worng you
dont change this part for net legacy ?

Regards
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
