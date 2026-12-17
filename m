Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93723606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L/rcSF+8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8mDi5CZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64FAA4111A;
	Thu, 17 Dec 2026 15:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6gG4Yc8_Yy3y; Thu, 17 Dec 2026 15:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD85041125
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797523082;
	b=JWVbQVvM0VDlhC28bNPgUGImWJWgpP0Ft1HR65NdWzHCEt6dBAP8xgtN1Xch2r0fnWQS
	 IFrfg/UEr7ykqT5KVWEatle22Bn+OGEDMR3Kcl4TOh++BN6XX1A1XZR1KaYLMwsVoA9J5
	 6SIgaRSH0NebNlwUi6O+hb2IWGteSt57SDG0bsIuxi5+RWgMnPBN34JZBX3cVMhYkdMav
	 xXfhJde4t4tv8712Dx3SV64bDrmd1bxsZUkJIozsPoK/CBv6A4hW2UgEoAU5gbUJwEfPj
	 jfa6ZgeQRL2zGsNoz7MOShDDmsxUuju88p1Pnzwxrqa5MLt37lteHiczZVqx8U5Ia1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797523082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9Z+SOMqI2jb2LQIYwrm18WBjcRoZxkR7zUI8UpNxu+8=;
	b=ldlxWaTWsChO99D5TY1LXn0FdiRCYG1XUBqmo/ZRetM2qI4mC8BwicafgDtvkS9B4Czq
	 PZE5KtjP013XAH/kSR0aV9wFHRrdVTJMPCbdeNJaxak0cDXiKAg1SwZORMVVzfP+u3czT
	 ncaqWjs5/G4354qvSOv3GuLYkfj4787hoxHdzbidrhrmoXy97am2e60ONhWBJuKEthoJI
	 z/sshh6eHBXzrOaQAdFUMl9QaaCE8YWoT0gqUKpU44KcNunSPys+/VzShJSTCp+zfuhUP
	 v1yf7A9NGgrW0w4Q2svpCC2an308Pdsyq+QOnoYPf27fcCquWO+TApxCSFCVhcPADWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797523082;
	bh=9Z+SOMqI2jb2LQIYwrm18WBjcRoZxkR7zUI8UpNxu+8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L/rcSF+8Nj/0JWm8y86cMWlFcwogu0Yo4/yrlDTXP/VyKiA3fosa17oXkyy7bwakS
	 WGIl2U8TwSRYv4muGRRPDshaCriuoU5ATu/secK69X2ffLFZbgzLzGz+vhDbzOj5gX
	 MBEdrvgeUB/EIEDfoU3D2ehA9KCFKNbG5B+U0+KkEHuziPbwtlU4BVpQsN3qovr9H5
	 1d4LNHCsQPyCcv/foyU4W4EfXOtWsWf9VCg6UVA4OC19QHPlTYZjYQZF8R42o6k/H1
	 1DKL47MGcB8nsWWH9xhBt19iRBR00viy6ioTff3E7L7YcODnibioL2VJEbbRyJ3nir
	 qc74L3Ft//LVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD85041125;
	Thu, 17 Dec 2026 15:58:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC942D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:58:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9F048219C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:58:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hhU96b5d8AFZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F2D278219B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=e8mDi5CZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F2D278219B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:58:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82DD161103;
 Thu, 17 Dec 2026 15:57:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBC01F000D9;
 Thu, 17 Dec 2026 15:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797523079;
 bh=9Z+SOMqI2jb2LQIYwrm18WBjcRoZxkR7zUI8UpNxu+8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=e8mDi5CZyQKooWj/Uct2iRLElw5FoXAHqb3SQKAdDmPuGbWac0OWusmHK6lvYaASO
 kJnWF0zcIBKcFfB8vQBcGOhuHcj7zRY1AuiGTjXdCZe/Lxnzgb73/QwQZ57QPYDO9Z
 5eBEfmKxxNjEyteUe9T6UODCeVqZZmCRLlxF41qa5VzSCoF384PIDv4m4nRCrTcKL+
 jcocNq5gI2wDnj1RuWZAs/n6GSWw5l7P6r9cfbwzvVByzxGj7nO99FxSns/Yw+w68o
 /CM4bxIFFw3NAkBa/jK/M82wDG4W0oKaXljMNdj7LVytH4TdzVkvsDf97PxUo9p4se
 b7vJD5OCgde5A==
Message-ID: <2f336d22-c29e-4979-8fca-31f1278228b8@kernel.org>
Date: Thu, 17 Dec 2026 17:57:46 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/15] arch: arm: add Microchip LAN969x support
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-16-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261211133730.975206-16-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:36, Robert Marko wrote:
> Add support for the Cortex-A53 based LAN969x switch SoC and the
> EV23X71A reference board. Enable the Microchip switch SoC architecture
> now that it has a build target.
> 
> Imply OF_UPSTREAM to use the upstream device tree by default.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v2:
> - Make ARCH_MICROCHIPSW selectable now that there is a LAN969x target.
> - Use the upstream SoC and board device trees. Keep the missing
>   SDMMC nodes and the U-Boot board settings in the local includes.
> - Fill gd->dram[] using the current DRAM bank interface.
> - Enable lwIP, SGPIO and the GPIO I2C mux in the EV23X71A defconfig.
> - Enable PHY_SMSC for the upstream LAN8841 driver.
> 
>  arch/arm/Kconfig                             |   5 +-
>  arch/arm/Makefile                            |   1 +
>  arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi    |  44 ++++++
>  arch/arm/dts/lan969x-u-boot.dtsi             |  98 +++++++++++++
>  arch/arm/mach-microchipsw/Kconfig            |  32 +++++
>  arch/arm/mach-microchipsw/Makefile           |   3 +
>  arch/arm/mach-microchipsw/include/mach/soc.h |  29 ++++
>  arch/arm/mach-microchipsw/lan969x/Makefile   |   3 +
>  arch/arm/mach-microchipsw/lan969x/soc.c      | 136 +++++++++++++++++++
>  board/microchip/lan969x/Makefile             |   3 +
>  board/microchip/lan969x/lan969x.c            | 115 ++++++++++++++++
>  configs/microchip_ev23x71a_defconfig         |  83 +++++++++++
>  include/configs/lan969x.h                    |  36 +++++
>  13 files changed, 586 insertions(+), 2 deletions(-)
>  create mode 100644 arch/arm/dts/lan9696-ev23x71a-u-boot.dtsi
>  create mode 100644 arch/arm/dts/lan969x-u-boot.dtsi
>  create mode 100644 arch/arm/mach-microchipsw/Kconfig
>  create mode 100644 arch/arm/mach-microchipsw/Makefile
>  create mode 100644 arch/arm/mach-microchipsw/include/mach/soc.h
>  create mode 100644 arch/arm/mach-microchipsw/lan969x/Makefile
>  create mode 100644 arch/arm/mach-microchipsw/lan969x/soc.c
>  create mode 100644 board/microchip/lan969x/Makefile
>  create mode 100644 board/microchip/lan969x/lan969x.c
>  create mode 100644 configs/microchip_ev23x71a_defconfig
>  create mode 100644 include/configs/lan969x.h

Sorry, you are adding way too many things in a single commit.
Split this into ARCH support, new boards, dedicated DT, new configs

Eugen

