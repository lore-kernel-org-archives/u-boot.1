Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CA6606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KTDi6iQu;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=bBtQi3oY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71E7380BDD;
	Fri, 11 Dec 2026 21:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HO2vFPiK8Ts1; Fri, 11 Dec 2026 21:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10CD280AE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797023213;
	b=b72Y7pGFd0GEhrSllzrEhsF4slSQfUdejYWpEDtZk4EChsHcA6PlJA1puh8Ag5GDbQrz
	 GOUCC4T+6I0KwkOAyT9fNzstcvXw70c6ILOh9oUOYfYjjkamQ2KSZox8kJFZfbgou/EAo
	 6eewb89SimJRjgffPeHjFpjhlOxQNfzzmCEGTBKDaYw29tYgK8kFSSgaBmhwJ3FzMQXGA
	 rPy4SZD88zT+EQ7LK4mAIifQ84ZAbc3knX47lLiEy0Zv/ncUKy2HHpZDUbe/Ovv56W4r4
	 n5BhPKYwFaj86ujPd8H+Do1li7IH2QLukPGJr/NQCCTZNeIVtf/RD8JHbDBGCfCQ/4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797023213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=75ce/XlTOnncXyQGhhMT06c8NNJb2c4rHyBD+k0jMVc=;
	b=amveUasXCXJ5Bdneb+jSnOccGPpoWj0xCkMupl9YyAIkw55+5jFb4RUsDO6ubtF+Q1kb
	 EjsvbYkrR+9FX+2pvAGP85AR0zl3mMXR3byux6Rnvz/7fv9GGrZKRJNiEKaWSx1CaHiUs
	 yChlkF0nN2f2XFoJDXU/lhnEFHqaFja1jSVrn1AZ8hdyr2NexIiaMwupx4vtnnIA9B5lV
	 HJA568yVD3D1q4q857ft8TLH275DckZw0zyUCLwYpEkWP60QpKYFuvNsl+fmT+XIb6XkO
	 7ZpEbnyhQm1oCF1T+NPEdz3zb9acHSwco5ie1iB8yZG6LYbq1k4c9ZMO4Kkjaj8q5nA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797023213;
	bh=75ce/XlTOnncXyQGhhMT06c8NNJb2c4rHyBD+k0jMVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KTDi6iQuZRd+nfM6vzc+iAB++jh16b05vLyRBsRbs8I11/hD6Ph4OfPb7RhWjOTaf
	 mqknRm8P2HqJDIKmXBEogHFOD5Etn43pdLqXzMGTR2YFy8qcMtfHrm+ZOMzHU/oeRo
	 Rk2Jaa+qKCGDnudT26zAOsxJZyZo1ckA+0aLPDJSSvuu0HYi19rAs7av7bGIx/sXhE
	 ZlHi5uwuP9NSG+JfrShEqMvKgCqg2q9EmPEa9Ps+RRPo15QzrwI9eFVR1OjIrM7r4t
	 E0G9Uvz123gSUB7pi+18jnfLDLKJ6/IVrx64k8monSNLGSB8c6GUEsF5peE3yQmA2s
	 7/MYYcHPloM/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10CD280AE6;
	Fri, 11 Dec 2026 21:06:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FDDBF3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:06:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9064E4042A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:06:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zFIgU23TdF65 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:06:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 335A440111
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.11.138.130
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.11.138.130;
 helo=gloria.sntech.de; envelope-from=heiko@sntech.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=sntech.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256
 header.s=gloria202408 header.b=bBtQi3oY
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 335A440111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de; 
 s=gloria202408;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
 bh=75ce/XlTOnncXyQGhhMT06c8NNJb2c4rHyBD+k0jMVc=; b=bBtQi3oYH6sOHTzMyMiZfHQn+i
 0gkJLaySFunruScMPFjSNiGvbCxXyOUtr6liCJuAivf3cmWT3Fjwg2mXpRsoNo6sNVENvrfo4BnC4
 zAFJ0vw4T5l11TmmrTv82p/uWnCt7bAeTgmY/yYTNK9Jg05ln36nY9pU3nmMEBpuu+Cgy9A0Aqgyu
 3Min+kDjg+P261LtKcubJDpFgrn8IcAm6GGz97QowyT+yWHKv/ZhkpAVavErrOOtBU7a8PoYU6I7g
 lvoBstP7cZwur+/hxbYW0rJvYVLqvc3UWOO24oo2TcLOGHKdjt5eGHlxeQxl9mCqPI/R4pa5hMJwW
 0yTfwwCw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Peter Robinson <pbrobinson@gmail.com>,
 Matthias Brugger <mbrugger@suse.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, Anshul Dalal <anshuld@ti.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Simon Glass <sjg@chromium.org>,
 Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>,
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org,
 duwe@lst.de, Torsten Duwe <duwe@lst.de>
Subject: Re: [PATCH v2 0/4] Almost complete Raspberry Pi 5 support
Date: Fri, 11 Dec 2026 21:46:14 +0100
Message-ID: <j3anm_eGRn63EvpXwnr5Cw@sntech.de>
In-Reply-To: <20261211192538.48AD568C7B@verein.lst.de>
References: <20261211192538.48AD568C7B@verein.lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Torsten,

Am Freitag, 11. Dezember 2026, 20:25:38 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Torsten Duwe:
> Hi,
>=20
> The NVMe part is now completely merged, and the board_late_init()
> has indeed turned out to be unneccessary.
>=20
> The remaining patches are simply the RP1 components for their
> respective subsystems and the trivial enablement of DWC3 in the
> config.
>=20
> Changes of the patches themselves are due to the substantial feedback
> by Simon and Anders. Some header file additions were (meanwhile)
> superfluous and thus got dropped.
>=20
> With this series, USB should work now, ethernet is still pending.
> Remember to apply the fix[1][2]!

can you maybe trim down your recipient list a bit?

Not sure why I made that list, but I'm generally not that interested
in non-Rockchip SoCs, so I guess shouldn't be part of any relevant
maintainer entries ;-) .

Thanks
Heiko




