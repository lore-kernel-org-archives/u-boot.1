Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BB8606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EwNoFbRD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etyLPxgx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CCDF403E0;
	Tue, 29 Dec 2026 19:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9CH6AH2NHJes; Tue, 29 Dec 2026 19:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1FFAD40357
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798572460;
	b=gPWlFmhxbWHvYslj9f9IU7+Tw6+0pidM1E9c4rOPk8zPV4Grj3Yr1YdAusr4myCBCsr7
	 5fU2Q512+zTNoSid1/ssgMsxSVCjYHUqU8ixg7+Et8jO1jH4ao+YxJl+zoAxxR8XuBELX
	 YStKRuObLZFmCRWfu1AZL5MPnpiTylOvrRloIMk4RtzPcsn7c85y7yDpOt1q3h5VHsFvj
	 Irgul8sFlZ9KqsHp6jW2Oe1lytqV0XPgIaYLQ6gk2llRxKKhx59D2kssehWGxJscYeoff
	 4qUmy2qkMOeP00uzHplGWn0AxAn5yhTbOI8gQOsrRe8q6r2sCs6zM7GZBvaWbij3/8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798572460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K4aYt3+6m68bYSUTxNJ3pj0Cr3zzTclLnXuPPR/7Sjk=;
	b=RUgWGi1NQ+Ppm/aFqpT6TDXl1e+zgzSAqnurzBbBfj62oNxY3IYPTxYGD3kYgAoanLVW
	 5XVaz2PehvDmFrkIzm0IpRINslPvtddqDosgdu/K77joCdSCstQuGi/Uo0p5bPRLqssrD
	 lyC87sOQOSUDRhvxSJQKBKAXi+zFHg53tUK6fXQ8ZkbraPc3KZXMhMnbAOyqXun3fWCte
	 YIp4RV3e7Ho35NI6EfeL5GkXx75VmdvfFsQHMrW1q2r7KN7Wz2g+Mt6dLiJZukJeZ6aK9
	 D0p/uWhQ/ztKZCSQdZSKEy7R+ahhgXFn5qkbMkI9+fwIneLL7rX0nXlXrFfRFh0/JvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798572460;
	bh=K4aYt3+6m68bYSUTxNJ3pj0Cr3zzTclLnXuPPR/7Sjk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EwNoFbRD/Izr/sEd7VqjScGfsqUeVUsiZgVQpkXaXiY0qzDNtDFys/erdoc4CStaK
	 lGFLxqKpxX9SYY0jG1lRdJ8KwJMLU9O60Gy6XNbjYUCpm05JLEZIKBdU7XthdqdyW+
	 Lpp3y+JzxINMavFciVKaV70vTYEqOx3HwcjSq5KBSXiwV3hsYgByeu8OCH345fy2iQ
	 btY+D1tS8MsUjBBf6TOHKVlzD+o1IRPvUP3OtvpkFFjSkrijnDCGEk2K6yjYPvY//8
	 u8HTto8mGYU+496DmhBLYOGoaPf1/dPiuhu/HoflU+TYS+19AflJciVmp9BPgG0Bdg
	 fxtf+fBTLTUMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1FFAD40357;
	Tue, 29 Dec 2026 19:27:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AC1F1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:27:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FFED6068B
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DgVxQSO9GFyv for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA02A60686
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=etyLPxgx
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA02A60686
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:27:36 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c5d8986e6eso2904728e87.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798572454; x=1799177254;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K4aYt3+6m68bYSUTxNJ3pj0Cr3zzTclLnXuPPR/7Sjk=;
 b=etyLPxgxeAs5erHNfcGmJmmS44aHu7qy0sM+SbaWxGRSh2JK5x3tzlClWM+kOyARxY
 DG+DlQ5ss/PTdXzPaJWBxtu3Sii97CghsgqCLRHuEfuwNT5kNSD4Unn3rwZ9y4k3S29P
 EtQexPTpPnyJ24//XTs1ia/FL4Mjcyua5ZU4soB92Tf39JlCQ/DIZDsBwxph1+5HstZi
 3mW/9gLN+LcJIbrZ/bpHEJEsZ3M04T9ev8I/JJVqBPLrqmL/q+4D3apfz5hCxfGeyQtn
 S4ZIRb8k1YJKGW7UIu8xrhE+rdtEV8FlEyY27WGkKlXVZTG/5rJ22Bl8mAjCJXP/knKb
 iF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798572454; x=1799177254;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K4aYt3+6m68bYSUTxNJ3pj0Cr3zzTclLnXuPPR/7Sjk=;
 b=FJxZlIwrHVPMy1rioVhQDa0BuJRZXfGa1BT04LZ0CErTRR3+d9NfLm9N5wi5n6m0k9
 Ogz+5fMigH4CMNay0akzvguGDRXkRdV1z3zY8P23loHi4gPRWc1lzNCSrmGlaBKdb+8e
 0bCDEu0NS+2or5F8nqBL4TpyEzvKlbeZmlUcGN+0NkroEW8pxtAYvDrQA+NlHIo6Kmok
 dOhDEsBG/+QgOUSdnSGjfG/FePQatOTUx+DtPtMUNJxVxja4GVYp7OF3XfgTxlsqSDCS
 mXTLZRxcu5F1a+v87ODcJ/16TV8geptlbWD6rDm38ar1W4fjoNqSFpQtyaVTxajxyQ4B
 a7tw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaMoBUwYCOdjdPkeBPQb4FgwUJ22qG3tXjMW7N8kwc7kE5Kc121uej2z8xv7MYtCx3VBCj9qk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGl9JLk4fMZoYzI40Fa0+eas4jmoEVuf7ke8x4fpqWsNuQ4Xr5q
 OXuwZFsoCPgMc1X1/1AayDphOn954kB5gSyq0nqqH/wutFRc0YtwY6T9XaVjJn+lQf0wAiq8oDJ
 f9h778abKtrZrNMY6WYB3jB8rewzvA80=
X-Gm-Gg: AZFdTZcwkeg5Oawz/11IiUZ186I9Aa/sNyDXgsLkXdQiiT3oqeA3pS9m8FifqZxwzdB
 fGAtkJszM/Up89IDzGux1XpRmGbhpor/rpatv+zUSSFmrzcj7yPNZyr28ZzxZzJ1NfpD7fU4HSu
 WDreKsNP/Hh8CV/T1q8y7ENA0yW6PImcPtibyIeDcLJKqhT2OzWE6kOXF1oZAe7uuyTMG3QVawv
 JBsnSLvcYfaeSrgUKat3iBvBXWXhpzTZYWNXdBtcqOmE+5sXboTkhDwN4T37HA/Vo7OQRzS768H
 vfPLhfyZH0JPS9aDgNDhKuBXdK48R72bgCgFPfmVtK29PKPVPFCkmVzb7xLYkc32oW4x8qtXycp
 kmUgTbNNpFhs9TEPrwGcBbpsd2w0GLa+bC6pg1nPpoa+EybxOoju39jBjvgLLvn7T5Ved13F6E1
 vX76jWYqTF4UpFeOBMde6ySJrZj4LKsT+TDRkUdX1ZPmbX33A=
X-Received: by 2002:a05:6512:3f03:b0:5c5:c1ee:3a46 with SMTP id
 2adb3069b0e04-5c5c1ee3bc9mr4893366e87.39.1798572454332; Tue, 29 Dec 2026
 11:27:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
In-Reply-To: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 29 Dec 2026 16:27:22 -0300
X-Gm-Features: Aa3M54rQPM4pZMbrtToB_l9Wye-rAD3kxbvMlgBzUFPkQDQmuAVDAc6b3nUcuKY
Message-ID: <CAOMZO5BU=sQEkqmaPQGRKM4_ScbY91ikhGLJi5GjBQGoZ_2oag@mail.gmail.com>
Subject: Re: [PATCH] board: toradex: add initial support for OSM iMX91
To: Matheus Barbosa <code@matheusmbar.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, linux-bsp@toradex.com, 
 u-boot@lists.u-boot-project.org, 
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Matheus Barbosa <matheus.barbosa@toradex.com>,
 Antoine Gouby <antoine.gouby@toradex.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Alice Guo <alice.guo@nxp.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
 Franz Schnyder <franz.schnyder@toradex.com>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, Ye Li <ye.li@nxp.com>,
 Joy Zou <joy.zou@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matheus,

On Mon, Dec 21, 2026 at 2:07=E2=80=AFPM Matheus Barbosa <code@matheusmbar.c=
om> wrote:
>
> From: Matheus Barbosa <matheus.barbosa@toradex.com>
>
> Add initial U-Boot support for the Toradex OSM iMX91 SoM, mated with the
> OSM Development Board.
>
> The device tree files are copied from linux-next (next-20261217). The
> board will be moved to OF_UPSTREAM once dts/upstream is synchronized
> with a Linux version that includes them.
>
> Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx9=
1
> Link: https://www.toradex.com/products/carrier-board/osm-development-boar=
d
> Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>

CI failed during htmldocs build:

/builds/u-boot/custodians/u-boot-imx/doc/board/toradex/osm-imx91.rst:79:
ERROR: Error in "code-block" directive:
maximum 1 argument(s) allowed, 56 supplied.

https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/jobs/187479

I fixed it manually and applied, but please make sure to build
htmldocs next time.
