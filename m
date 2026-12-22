Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107DD606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0hloIqz4;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=tZyga9i9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75D1E60A68;
	Tue, 22 Dec 2026 18:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JELez-l9uXrV; Tue, 22 Dec 2026 18:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70BF36078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797963568;
	b=eHR07JzgjPILOnwcF5qF7Wh9akp6kncpMISEz4t005h+AqCfu2FOGwLEG5swKsi2+qwx
	 lgH2vW5dAL/AE027dpDWOzTBg+SIOmrB279EayJqIX1FWRtC3MuFAVNP5VdnRjc0y1ICN
	 A88ycFjn5JPmtWLi+IVi7INyeL602TeYz1oVsBj6MtyBaf0u35HqB4gh9loUkZdNQsFe4
	 8zh6i74Fw8O6Qh7FxN7o0qjVAYkyqCgqqw/ZHke1QQQgfXQepmBujxz7iV7nvyQY+ktmo
	 Rqlbk7tJmU0Iljr/qUFhB7Qqsmz+h0VyHthBAIynjatqMf4ebCnxyYF2oqYB3nk2SXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=vx4LleQvxT3eu/f+8YacdlToqRKZb+fK3MiEnJ5a1vk=;
	b=P4KxkGL5BsJ213PjnIploXUYJ7+DSmwmCPKQqoJZex5NQiQqQXdEN8LCOOJgbnfIPMLA
	 EjUlvFP86H/J7KJgtpeeVE42JJgGl6VybEgQvVrjEVcjlWM4Dr4QC/fFRqFpI96/vvBk3
	 UCSkSPA257gavE/h/z2SDPie5we3LxaUMFuyFEiqwuJSQHCBoieacWMlhQUVEdmOySBCq
	 uDcQUbdw7HZJvhQHZUoK6zAER9NhjhQf2qZYOOxy03oRy5Xd62jpc7dEhCLaFk1VQitZg
	 j6orooHibclHSUdhbYVic2eBeowET9Ui34tDZQvQAUqX8Uu9uWPvkqpl5cDHbAHumTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797963568;
	bh=vx4LleQvxT3eu/f+8YacdlToqRKZb+fK3MiEnJ5a1vk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0hloIqz4osaKE6RCjDdaobtA6MQjC8Y84aunjjXYQn+mlMdn1DHeRvcrZ62YjPQnt
	 VKTjsUCZrrbss04NBdlUtQ2nUkx0+jtWi/dAe2dQSeJ3T6nMaLZgbOlqZp+s3m34VC
	 R3L1wbBUWKkGRrqJTXZVIF2HHR9s4K0ULKO4btH8oF01JJnjuqkM3Xl3dMqpJYQ4bu
	 fuk+eoEAc+hq69LqOFd41EiVb/TOxpjbqzf5RLOyrJC0LGSu+jgciSlBftW/RYBeTq
	 A3QBmZW3CCK/8NdHX1nMM/vUdr1554mWg4ZAIAYd65W77xSpWcSiv9LVl9bdawT93b
	 iOicmxoTeKqnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70BF36078F;
	Tue, 22 Dec 2026 18:19:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CB9847B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:19:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4A0834052E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:19:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RjLaoMgu3vCd for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:19:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E316A404EC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=tZyga9i9
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E316A404EC
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:19:25 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-5848dfa446cso545775b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797963564; x=1798568364;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vx4LleQvxT3eu/f+8YacdlToqRKZb+fK3MiEnJ5a1vk=;
 b=tZyga9i9bfXVkqypSyrXxmF1gW4LYbDDQUFmZmbaO/pV9ZJ/KqVrLl/Ugg7lcRTZGe
 NOoRhARp56DdIj2m2mfjYwIWSk+nbXpcxNHaz8BKvyOkS3vmz1cgnIkqIIDcAXam7t+g
 g7IhvW4JgZCgqGQ3AbvPY0SkpBko17oJvcwWU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797963564; x=1798568364;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vx4LleQvxT3eu/f+8YacdlToqRKZb+fK3MiEnJ5a1vk=;
 b=wjNPKAQh9gk39c0BTr14Gs9Z3Qxbb43wqPwENngFtIJzajwwOTGY7cYeou4O/BnIUW
 /BQfo88ymDolonrFAzo3CfOZdt+cKKc7sP5thBuid1N+3onUf6X5XarhOCy/YpQ6DoBo
 /mfzjamzHzTDLl5OvTpguq/ovZNmVJUm2gjqtdM1Sv7wqteKzABQYEBt3XB0A0ex6x6k
 slkkhndzlatjTGvTOFM15WlnlW7px8IaaEpWwjx3Jhn1iqr9PcfUkwAV6mys3kGATv4d
 Ye7RD9iAKR0GCMBDPdzg03EdrGQm5BNSYyDStsAGeW/gdg0a8Gdxc+grZNdar/rT7L5i
 Gdmw==
X-Gm-Message-State: AB4q+uEC3VGpRlgxfZ4LGbHO5IntK8HzVmS8WtBWf/4HgyzyQa93dUXT
 KvD1cF3ILoR+7hE2NgcxEm21pF7hXLxFkF9l4vKaS3RPosVbT3mr5uwCM5asHpLejHjnaujNGys
 17WFisCyw7g==
X-Gm-Gg: AZFdTZdzSyykIwS2JKRnUNaoz1ZW+gluWaGeZb391a9Q1mesgX0ntou42HfF7XpzUEn
 qC+TJvy9NuQGZg2mcDKyTxGyV9ci9jcAU6neCeKplPdIw9+6Ouiaze+FRRimPpMgnhPceI8fFHr
 HNEmA/8+0zm5hJA0XkQm6X60GufehJ1Nafa/VBHtSJ3g6W0gs0kLkt85JbpT1WU1A2zlUlPFKsm
 pGzL/T3YppTi476z//uBidG2e+JaCwwtx7tAbX1Fxav6XKfESB4OxxRVghsqUjdxtVilu9RkXXn
 kGjWaez6R3wDkRrx7MPbZG7+Mb2eY+pezKEL5PjgDSLtuSAB4lZjbU7aw3fjiBs52wSi/iUvBtm
 E0t+C/nysFW+lainIqPfbhyXwui7hvtCO2jWl7ZpYJ5Qijw1tqZ0QpCqQna3jLMOtegxdJD0BuI
 ysMyWOvOET5QormBCKvGB9DzIYiYyA/3vw21HonOeoMSsIFr+9zYLF7Jm/LiJa9JFqBlVrIS6FV
 JgBPzh5rRxQ56iif5PoWwK3eaK7Js3sxGRV0vlqDzE6gtlmGqxGAKSKPRCrz7aQw0DCGhvNMu9c
 L/cRygq3M5WFqKEK9kX0rJKKypy/FsJ7uNWVzMDXOYTMB7RwMQ5Vdi6WCLvphG8RvpLUJhya8m5
 brHS3lQp7LVnZJg3V/D89WumqlBAPRBCDakqD/quBeWe1hwohQVbYy0ekAG0QRX9Fog2/mfSzTV
 UmMj/xSUM4W4wL+gZ7oBZrMUy25lIlvgNCwWzQ+99UKxx3SnZMCcAKtg==
X-Received: by 2002:a05:6808:1713:b0:4e9:df3c:c45c with SMTP id
 5614622812f47-5899c7ba78amr2466294b6e.19.1797963564558; 
 Tue, 22 Dec 2026 10:19:24 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-589ef84f814sm1581356b6e.2.2026.12.22.10.19.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:19:23 -0800 (PST)
Date: Tue, 22 Dec 2026 12:19:21 -0600
From: Tom Rini <trini@konsulko.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] powerpc: add "memory" clobber to MMIO helpers in io.h
Message-ID: <20261222181921.GH7757@bill-the-cat>
References: <179785280886.659214.14119953994309310702@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="P640ADUWzMZIl735"
Content-Disposition: inline
In-Reply-To: <179785280886.659214.14119953994309310702@otcaix.iscas.ac.cn>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--P640ADUWzMZIl735
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:33:28AM -0000, wangyang wrote:

> The ordered PowerPC in_*() and out_*() MMIO helpers in
> arch/powerpc/include/asm/io.h execute sync/twi/isync but omit "memory"
> from their inline assembly clobber lists (unlike Linux's
> arch/powerpc/include/asm/io.h). Add "memory" to all ten helpers so the
> compiler cannot reorder unrelated memory accesses across MMIO barriers.
>=20
> Not build- or runtime-tested on PowerPC hardware (verified patch context
> against current main).
>=20
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

I'm sorry. This strongly implies this is just a by-LLM-inspection
problem and as such, is not very helpful nor welcome.

--=20
Tom

--P640ADUWzMZIl735
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayq/KQAKCRAr4qD1Cr/k
CkX+AP42yUTJ7Q3bzPHrBG2FujJWh3LzwPM1kQdUwHGcSye23gEAjbCxxnJ3ZKog
3sL7Jcsgx/6WnJj1sOtGzYaQwBllGAY=
=KA5q
-----END PGP SIGNATURE-----

--P640ADUWzMZIl735--
