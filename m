Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E55606A698
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FOSLfDeG;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=MHwP9ZeG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74FBC60A37;
	Tue, 22 Dec 2026 18:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TGyDYwRnXJCf; Tue, 22 Dec 2026 18:00:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB5EA6087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962432;
	b=QCB3kD7vm8x4Vl5SOre/ARaeTh0eUUz3biSa1UK9UIBHo1A4YC7/0fcDvAqeQD8ZaA4v
	 kbGdV48qgbIMR6a7y4lNQrhbwiDsnnYupzWkCcHfeQ0c8CmUR6yzs366O4ebgYI0bDFX2
	 spTr5GHGgRZYKnOf5ib2p8UK1IdYlEZRWFq7vhHy4FYGg+syb4dB0/Og92LvC1+wOgMsp
	 JdkBBwHoCr/CHXIpTRict9jgP4tJ7M8G4qg5kCpGlxqXHJOmjQeE8F6kxoGm1+j9KTWXB
	 rvZ2xquptfhqVfYtH76FK+eOqXhMF+Q4vTJyV0KrKKDlWPTRgVHzmNeR0Yw0zsi6tBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1p01vAY+zR7l1CsORMLOR4lOkzePIigqAuMtowUo9qg=;
	b=JWBYgYWMBL9njeDcHQA8oHLc506iITSJjWlr7m++wZf0aMFuaw+ILOyyc5/8zRmgc7aD
	 MT8lCJsiq16XlAmC6lW/r2mpcWo0TzP0HrO/7aIzPKaBkaRz7UKfI1GG4lbr1EaayL2Eh
	 gEc9VNfneEUdDnWBtV2sW8+POXZU7TdAMjH//iebUwlZSD1TtlGwiHoyqS9zh9I/qjfCJ
	 JESL1TVhmrofCAFbBLu1fkmeTKbDo6AYWNaFVYGFPUBVEZ1q2EFVosW88rxMBC2lAvo2a
	 IHo0vmLwEdYw+S8XPYm54ByNn05vGDjIj+vFcjZ/v9YMvy/rcloOmH36cDAp+Xq7eQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962432;
	bh=1p01vAY+zR7l1CsORMLOR4lOkzePIigqAuMtowUo9qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FOSLfDeGVWVq2Z5otmZDOexRaykSpVDExn6/UC+QchGPzSDVH2eYzsw7Y+UXCKtKj
	 oU0/JQVY5RFckLgPk+a1Mp/jSr8Cvy3ep9aHINA2DMPdZsDDlaKb/v7Wc8INQazHx4
	 IAf3j8My332lMYj30+fCF/9eRabVclGfWyKDqBCQfsvx+tyIAuS22Gqiebe9vDzT4D
	 E++PZKQ6KCHvBiIW44a3Ve0hvCldDCXtm7/EDpF2QopUepJKAdKBV0Fz83yZLVNSBO
	 PcNEka9UNJxyTsmbn2c7P0qzsav7hfxDc3eHeLXt9duiYY7gpAlnvBrskPA31aBAOe
	 Y+7bmmZXtUZ9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB5EA6087B;
	Tue, 22 Dec 2026 18:00:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2545A35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:00:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0B9D480E59
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:00:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iK1sS3urI7tn for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:00:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A27B80E57
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=MHwP9ZeG
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4A27B80E57
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:00:29 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-866744e30b7so608281a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797962429; x=1798567229;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1p01vAY+zR7l1CsORMLOR4lOkzePIigqAuMtowUo9qg=;
 b=MHwP9ZeGcjBwOCAqbG3vR3RjzirzDuIEp25ReZHtOVInKYmtxIRi5B2pmG7Kr5kqAk
 EBi2RzgUFVIOdX6yqLOJhgP7tvlhm7cffZaIzk0ny1tcXrMRnYqmlRwNxzsrsHsuwIbb
 XhNC9SfyQIiJzY1JlbIGiWKU7tmfx27J/pL+8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962429; x=1798567229;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1p01vAY+zR7l1CsORMLOR4lOkzePIigqAuMtowUo9qg=;
 b=oFhZCJrELM9Fu0dZf6t9LbZNJGq7ewnxt4S61lT89ted/YrL0cByqysHEIPu8KSWtt
 8Wo6KKxjaPJtFqp22/BgKYOtrnnM4URnk5K4WKcn5dc8FN/kyG4jjWSVvcbLoB4aYRS5
 7/D5+uatPrblk7cO8RK3ZQW0GQSY5xK6NwgipZIJI8g/FYBm8c6MZIK3krVOF9Qy/LCS
 ceDIo4xtVdOv341GKGlqt9kXooDuHiO3dO+yirm8/sk8isNEG8G7ZsSggyk3SpVIE8cl
 0uFPMO+FknwG9EYhi1eTvIJdD6ZwAOQfay2YQva5Tt0cQ8SU8++qpZ0txGfVbvSGz/dY
 lzGg==
X-Forwarded-Encrypted: i=1;
 AL+hErEzunIdp18T+Hv3LQW8ETeuzDY8PY/Lh5mqudweaJkT4hiIn7yY0dyCW8uAZlubV1Fve1gUyn4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFCBjFcmW4K/mjeXUMWRNeJxrgobBWeLgAX4g31lY23Dc1nu3WO
 ObTn+3LD96Nu+khE9iC72TvNNnJedTgez4vjOilS/XUJZxrIZg/QxSQlAn77Z1G+An4=
X-Gm-Gg: AZFdTZdj2XEROlSKVbLF3/IHJUpwUZ0OEw3URTnHVdAsuziUsjMhVCtZyM7momC1hB0
 IXSxWcoluBMcfGCkoRjQZSRoMilGJIKHW+uuUDbdIWc6ce51hDbpCsFKVHW9T9QwaG2KqkzKofs
 TYz/ywhm0J37msHQDmYZI9XyeEs4XVZic2KbOiJrGNlDdyELK1DIIlVSaZ3405V7t065xhY6oGh
 KAqMI1oC9JoONMRli4AZRgI8yndVcr1Gm2s0TDn0+dgmGUg0JFoImCwY2TGd4flHzdwtzv4Lddl
 5l/cyMuZgnMX5T3KhOZLvcm0txx8ZBDnVx9Di6XbU0sCJnHlCrmmo6lG1G+5E0oymw9lTIFMZSU
 AXREmI/6oMTpGkqC4MY88WKY2wZTtVEVjddhgu1CQ8GhQ9QoZEOUyTDxqpFgVF2WSvJZErGSZmy
 BbJb7orkSRVuqIc7smkypBhYfrflV2fELR+yHjE6lHDovynb1ncCrHuKpsDzsMKwZGygRKRR7Wa
 IKXGbQUcsnup4IJtuad/8pl8D2fQxTLzzlgyXWMC9l6Kuds6THLPCjGGLIskIqjW6pgin7Ys/m/
 KoMPJ6FLN78DEZz/pf2Qx6ns7vcXFZFEgDOmFCSiH8Rh6eT5Jy1x7OZmXFJgifpsRr5vsvrpFlt
 c47j6mQCQtuLC9nnMWecL/cI9mEdcducEuS9cxtG1MOeP/CQVxEV1EmhvjQv3tXbYYRCLUm07Mv
 zz9zOyiNJfq28Ue1m66NBC9OJQ0+4HVTgWze2HJJyMVWyxc3yQF5p2Ag==
X-Received: by 2002:a05:6830:906:b0:866:67be:e14f with SMTP id
 46e09a7af769-86683fe09bemr2393956a34.6.1797962428908; 
 Tue, 22 Dec 2026 10:00:28 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866537172e9sm10628779a34.2.2026.12.22.10.00.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 10:00:28 -0800 (PST)
Date: Tue, 22 Dec 2026 12:00:24 -0600
From: Tom Rini <trini@konsulko.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Alexey Charkov <alchark@flipper.net>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH 0/6] bootstd: Add a bootmeth for OpenWrt FIT images
Message-ID: <20261222180024.GE7757@bill-the-cat>
References: <cover.1797638783.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="pl3MEBHbp2sSOakt"
Content-Disposition: inline
In-Reply-To: <cover.1797638783.git.daniel@makrotopia.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--pl3MEBHbp2sSOakt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:08:52AM +0000, Daniel Golle wrote:

> OpenWrt firmware images are FITs written straight to a partition. The
> FIT holds the kernel, the devicetree and, for a regular image, the root
> filesystem as a loadable of type filesystem, which Linux maps from
> storage as /dev/fit0. So far OpenWrt boots them with board-specific
> scripts in the environment.
>=20
> This series adds a bootmeth formalizing and enhancing the OpenWrt boot
> convention. It is also the first user of imagemap, which was designed
> with this bootmeth in mind. It aims to add the framework and a minimal
> viable path to boot.
>=20
> It looks at the partitions of block devices, accepts those holding a
> FIT and boots one through bootm with an imagemap, so that only the FIT
> metadata and the images U-Boot needs are read. The only thing it
> changes on the kernel command line is the root device: root=3D/dev/fit0
> for a plain filesystem image, root=3D/dev/dm-0 for one using dm-verity,
> both with rootwait, and nothing for an image without a filesystem.

I'm assuming everything is checkpatch clean. Did you put this through CI
to make sure nothing unexpected breaks? Did you do a size-check on the
mt7986a_bpir3 boards to make sure nothing unexpectedly grew and that the
size growth feels reasonable for a new feature? Thanks!

--=20
Tom

--pl3MEBHbp2sSOakt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayq6tQAKCRAr4qD1Cr/k
CkvpAQDAMmR6eye9OIZB1RHx1nnQlxGGIhNuMgpR4P+J+KGmswD/Tl4g8TW7xIUd
cQ81k/ddqTjDIkTfbHO8bBzno/8Q+gk=
=xXUN
-----END PGP SIGNATURE-----

--pl3MEBHbp2sSOakt--
