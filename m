Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DD7606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JNdJ6TYI;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=p18+D5ka
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CEF4606EB;
	Fri, 18 Dec 2026 18:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2WjjeNyxmlj0; Fri, 18 Dec 2026 18:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8AC476066F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617721;
	b=E/1pJw0thtsBnzKyE+UYJy77+1cyHINUDqf4GJZ4UbEIezbBRP3y7u+W0chVGj4+DDLu
	 GxzQ8k7+ivisHQe+N4re9fy/ePeWD9XQiOizC2Gsgmg79E52mL1O9E6/p4COWdhTAT7h5
	 ao8MSjCZeICYO55QhRwsfy80jNLtEMM56s0gYWSryAtIBZc6tD9keaMAiPbXjjjvMABfz
	 xDqsdSyzNsAGlTLzedQZ3FlBnI4ICyZqqGjUIOj64dQ2B2BjVO3GchZtD5c/T1gORzSdj
	 bWtudK6qTM5U9IrDTqIcuLuAIopsHb6c16gTksb1Rpl/A/j7Sd5Z7qxLI+k8CPBBFaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3VCEEXgFIXYu6YUJ3QH+OhFAoa4rgjWewyLtA/9KP8c=;
	b=fqWdJLuM7DOAKmkSR1r5S8n/KJTdRlqf/dr4MnkjYGTEPykApZrVCEi6f+bYhuqydkZq
	 TzIFSTftUxT9b+JE4c7E1T8tdhe+y1KkIxmPANvOrdqpY4MbmXnYh+oX9K8c9JnZHPxrG
	 EIzH26F+o0VSZa5Vi2iTv9Zj6rVwXeOMcXqJrn4mGGoc5QgUURBFJUglLvDjx2p84EWLA
	 ASbpCTQ0Pm2/33z1EC555JWL2j6E2scM8gBhwOubr9yi1wB7uk+ly0dabpBaEZqlV7gDs
	 HqbbGuTv8ZYGJ7kFfoiu2Esv1buQrDKtroRvH1b/bpyChYNw0rGr90u0Veh3LS1vQaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=p18+D5ka;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617721;
	bh=3VCEEXgFIXYu6YUJ3QH+OhFAoa4rgjWewyLtA/9KP8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JNdJ6TYIJnTFgwBanuc6/ehYhgpv/TFIEMVpSJNZMqI1r51n//TCwrSZwG9LsupH1
	 drESZ3dvsmnASjuDdWZTEkSZLuYt4sGOSu77HswD74pPYhbYIzCCWr4V8QT4CQQgsY
	 9OAZzDTFbRZFArMNMZsnDopG+xhYA6bhGY9D0Oqp7MbeK6m5tOsTgQoqaBUyD0IoC2
	 XLGW1+j04Q5p0tXVsXBarcqxCypxVQT6jAUKIOhKIREg4uybL1nVa+v3823qOPw/2E
	 Wf2u+i7mPWOBoMa55GmNSjOo9ELIe4aThMcWGVz8+D28Vstw2kH40Hip2WLBLx9Uyr
	 EPgQcwKOQqwxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AC476066F;
	Fri, 18 Dec 2026 18:15:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 54D0125C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 468C86066F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3u7w96H_NTYW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A10A360657
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=p18+D5ka
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A10A360657
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:15:18 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-86288992de5so660704a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797617717; x=1798222517;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3VCEEXgFIXYu6YUJ3QH+OhFAoa4rgjWewyLtA/9KP8c=;
 b=p18+D5kaOolseKL+UHIPje/sx5TBhiLsRukjpT2x9IhbKy/HRUmhEQnIc7U46vS/QM
 wO4QV9JWjXzXz6zWxgFga3niXVxdmW1y4eZJQsJ/fHakRXSQchqD6MEpiEp6EHVg+gvr
 hXypqkDUhugpmX7GqCZXtk/2ipAQBkTDt+I/s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617717; x=1798222517;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3VCEEXgFIXYu6YUJ3QH+OhFAoa4rgjWewyLtA/9KP8c=;
 b=A70SinRdX5PNWzMiwL9r/VkaqFGW8m4cXrboph0lVEnCen0Vvibmy8iK5TvsrCWj8w
 1B5PnTEq7hFIJPXcaErJydj/hjZEnLWt8+19Y5P8ZgrBhclKKrm5qb4hLFfePVizWA3I
 ruQ90MqOrVDhlMmBDG1LGczHDQKFhyhy5koHTBWmaKpnoNmbZriTRIsgAoV76BZSAohf
 /mbOAtpKE+e49MpQELjFRPzo2iDQegtRD4vcTa9CcmADk7Nk05AyDo2CJFUyoGZ4nKSN
 pY3ITWcfru6cxIvi1yVgiqb/q0m1lhr3o893MvUnCY2Y7lrjUMB5Jw7EAeiJ/XdDipIp
 Skmg==
X-Gm-Message-State: AB4q+uHQZuo+UyJ2pzF7j/XQkKIVQd1tei6HqMPUB6QfNGYe1kRBVgBg
 aA5u6KxQCzUV1A/ULt88pjcs/Nh6gt854WR21Ei9zGEiG4MXgG9YQBIjKNLgI5WbRG0=
X-Gm-Gg: AZFdTZcwzcJMRJf6vRGMDaXqyPvGgjxuyu/ZguLUFzEPJ39xYvtWbAhi5NFXbfAjVtf
 n0EQ+PrmEbFgz8nJK8wkEGLYAv9xloP0mJbXfmksSf0tS0yVS1kQInSs6aazErlcxxbV7twvc0z
 vlpDQgmKbJUxnrxcLFrKJL/KxPlCNsXHl3XaoENylZEiwEHiIaBzjPDHSjBbKF/GfTq2pPhUzBd
 JY/w3O4YFGM39BDnVM5vUhfMt3tuOueyrxESaVP5GgXQspVs8nxzo5C3LKCdyvPFLgSevNdJ/3P
 Z4vyLKddH23mGrJExpM0V53To94HpEQJIGYO9XRI4o4rp75N3ccFJecqFcwzvu0qVdNw/nApy3b
 2lZBPpdqnsmXULlIHvemOId12n8dGhdMZ2u6XwAsN/xdvtIAEuBxByOaKDf/G7cwDAiUxmy6fW3
 36a03PEipZlJfvC9rt7t+tD9RUy2unsImYt0TfLtZTlTfMY/AUpduRkuqBYrlMdN5OJVntWIofm
 kyhxDIDBOeHMS9/Ohcu8vm0AFFNJ8sf6u/Hr4iCEwN+GIQc6SLAMJTuzjlDOqY59PLE+kgHp7mm
 2g0aCkB/wVMG51YrpROZAlCQZbPL/JgGO0nbuYfDHWzC7F2Vax18HsJdiPAU45feCoQ23/oFzzp
 Bd3W/LJclXMXsHyBfYAfSA5xFs+9aVL9rsjXaOmhyG5MKHl1X5v8m3BEXmqsJNS7u79v+LOmJMe
 Ybn0074XGkHCO67LxPFbIKYYjVD1EbT6QmXrWbJXPy9T2DErACZV+t
X-Received: by 2002:a05:6830:b15:b0:864:44c2:e30a with SMTP id
 46e09a7af769-8664756ffe0mr514612a34.3.1797617717335; 
 Fri, 18 Dec 2026 10:15:17 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dff55sm12518927a34.21.2026.12.18.10.15.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:15:16 -0800 (PST)
Date: Fri, 18 Dec 2026 12:15:14 -0600
From: Tom Rini <trini@konsulko.com>
To: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 2/8] env: flash: Define env_ptr in every build
Message-ID: <20261218181514.GV3263933@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Uuqs68RXoF2aQNsF"
Content-Disposition: inline
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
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


--Uuqs68RXoF2aQNsF
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:47:49AM +0100, Cl=E9ment Le Goffic wrote:

> env_ptr is defined under an #if that lists its users.
> The redundant save stops using it once it moves to a shared helper, which
> would change that condition again.
>=20
> Define env_ptr in every build and mark it __maybe_unused, like flash_addr
> next to it.
>=20
> Signed-off-by: Cl=E9ment Le Goffic <clegoffic@baylibre.com>

Reviewed-by: Tom Rini <trini@konsulko.com>

--=20
Tom

--Uuqs68RXoF2aQNsF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV4MgAKCRAr4qD1Cr/k
CvBvAQDgPz5mnAB58D9J/fDaiUoORDrU4NlkUnoBbihR4tv5vgD/TOp6nB1N9nU4
8xYl9g9+1z5BU8+fb99cGGhp3zUTRAM=
=Kfas
-----END PGP SIGNATURE-----

--Uuqs68RXoF2aQNsF--
