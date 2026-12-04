Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B1F606A330
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 12:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LAVQwkDL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P39FwhXv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4594D85FB8;
	Fri,  4 Dec 2026 12:06:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rCGCxzy-Ij94; Fri,  4 Dec 2026 12:06:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 72E9785F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796385960;
	b=CuyOsZN8Rpv+Yb/vmRBV+y1qE+Gx+4IY5lQXGdi6NvdXbGzABCQgsRrqKorNGooEU1ng
	 dE2dTNy0Z1uYXo4BFVkVEeG3RWGOdbZ5g0fohXKXcXeOGYNtOu34aQZLra3hGKay3808D
	 gXfGh4bzzazK9NM1IKgkJGKLXy72DqMSwyfejqqW5PplCowxf7BRx4mhHH45pKD3Npt93
	 kfRi+tAURhr6Yala4/pOVUzR282XIFkw0ZXDPYi0vUYpqVAkK48pbYjR1Bu2jym7lysVZ
	 pYBOXeon8HjNqUGnk7vTfLhFC+y4Oy3bBK2h0o6goY1dlHEOAYwabJ3DwWSVXmHKsXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796385960;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=O76omqPjoPRzvuLenB8VgkMKj9gUZcVe9PFUymPqnDY=;
	b=hGHmZnOLwi5RQG2FPxILcwCQQoYZ/cIZUJYEg0amM5wvpwhUUcssbcJmesJbxjLxCGcN
	 K8qiZ8mwFW1tAcZSOTy/KUoOUFns9G3hnbP8d/o3R5CXXJpyrXyHiEMYkqUAqXm+QCOXd
	 piS6EXqICrjKpDra2TiA0+CZwdquZMGGIwly6Ds2MfslxUqvUjpo3O5KrBQe2hhxsLdIf
	 M5mLb7ZV8f8/akg8nbz7MoADV+HHPw+sADJdnRHgMvfwcjh1zPQrfy4n11YK6pARhi+Fs
	 ekfBndWui1lb9kWDUc7PxSYs/81Pr7B28WX7jrb77qPpTWJggJT4J9BL8wRDjLQWsnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P39FwhXv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796385960;
	bh=O76omqPjoPRzvuLenB8VgkMKj9gUZcVe9PFUymPqnDY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LAVQwkDLyp5hxw9QzPJ7og66nXuc8GQh1NPiMQbH3o31eFZSllphQshQZ+COFXSp3
	 FDd6tSVusLXaBaFXg06tge1sH+ws8kCdrn7km2elirOfQ8QTuNC+3hHenMDg0CcsPY
	 /Ntpo6WabNvJQucMnODZgvMfIOlxlDEfFbUD6Ey9u/j7M9EnqMJZIGkwAP2S9Qh5MP
	 rolWOGIQrhLpp6CBVgPTYpQOXLzqfEbYZZrWAiWq7Jm4P68JozRfbpqOVOqHVbRN3J
	 LW/tg/Mx2mNLVHkumarh66xXdEOiOnje+kx0spPz0Q41gB0BIu5x9yee6Qgx4BaT0D
	 GOirCby/ux34A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72E9785F7D;
	Fri,  4 Dec 2026 12:06:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 652F4325
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:05:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5703785F7D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:05:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ts2-Q4kg9GZi for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 12:05:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E2C685F1E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=alpernebiyasak@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=P39FwhXv
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E2C685F1E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:05:57 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so5257165e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 04:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796385956; x=1796990756;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O76omqPjoPRzvuLenB8VgkMKj9gUZcVe9PFUymPqnDY=;
 b=P39FwhXvloWoMn6l+tmUmt1ED0r3agiBdDbmUeG09D3gKJRf/sk0zk3dCf5DW/1VrF
 tc5+4SwvWKbQt9uSdJsbUUsxDZH1Vj6DUTxWNatu+uFmUTqi496SfoTNctNm25E2MLse
 KcMK9UM1wBAtqoDpoF9Ia1ZO0J9U4GxoyUpnGKrTVj2rxjlVPHWIP8cTBRoTz42yTULr
 ngbhGjmgxBR3NF61U7XMKw0ReetYh+mMuuk7iNc01IEznquTrH+SvThhD90H2XFXuzMy
 za1FtcVVZA3bTv10hBnWT6sPqp21UAgE4mUvFlxpvaasmeyKD5J4CmB1jeHAyi2NwjmJ
 lslA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796385956; x=1796990756;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O76omqPjoPRzvuLenB8VgkMKj9gUZcVe9PFUymPqnDY=;
 b=uKTyMu1OBf34pN1UbGQvQgfKpZ46IpxAJYz9/voL4zz0zkKKZJbpoM32vdQxYTag1I
 u6hP9WU5KrDD8iiZcFzgoTozG3JAIGN/YBwLi5oefgZAW8sHh59J8l2pzAlGeD5ESqMp
 6swdqhQS0uBDJcQJ6RXsT4LrcQ5ZW3INVaBuWOuyIOzQK+Qu7CCxyFZIoW4mbbr9IiAU
 XK1WY0K0sFl/LWv8u0qG1T5ZtFsA5V++IA6u5rexGUMvdYXrFXppXg2MgtKEXsfkdrtY
 4kQuk6cH6LUbay5DYCcypCiHMhgiNt1AJwVaYpRLPlHWFPn2cqAHEjhYMJPrCqOTZMJY
 fyZg==
X-Gm-Message-State: APuU4Z8JioeX3MPDwm6YlC/Xg1WKpJrZXg3gqEW5IcZVr2w6ZmyXhsra
 hH037KQNhC56dYb2khbNJf+9+7JZRoilIB2pQ8JwCgFhtGhNgSlrvEbi
X-Gm-Gg: AZFdTZdda/Ie6sCVc/q+qYkJaMdPKlKA9EZIa05pF8+zhgZLUh49rPVCMUZv/+MZmSj
 UpZTPZbWUnncmwzC2yKN5Auq6lOLY3y2oxfJd64u661M2hIj/hMnjUaQH4MzQt4XOjqK2CTPqep
 Bb0nhAlODxYkSgj8gQemQaQ3s3AumfMGMU5h9XTE3e3Co5KUB76kiMGgw4u0/hnoOjJpNK0iNg9
 yBGHsLj77NVFCC9/JLTSP9J/mXypkBbSoXp9XYxLZ1+q8gt8Zm9rXRZHwpEb0LNYh3fJGUuiyaG
 M87F2GwzTGHM20NFvbOf4YaLH5X5WQ3t0sWAZeErUq0eiKr+dPua/JDxB2iDuj6QQdw6Ini6vV6
 MPNX+MGzVA7CzFtThWljK+FEUwOOtCv73ngaMj/h35bsQPii3wHvGOkRk97jrQFUuMU2iWuTrG1
 QhRLFWOrtDxq7ltH6377/wy/vMD3P1sdlUl9oKHWfXJouSb7rWKyXhI6xh8A7/JnQ2EN2Tk/Wam
 tp9NoXoVuRTs0+sqczn9KfEXL8XrIb2arwpM9DiZge2JsXATHNo0Bzj/M58QFsFe/FpqeRYuo44
 bfPLaKK78kJW8XqcFGHPSCnXxMmi+J6uxQQOaw==
X-Received: by 2002:a05:600c:8b46:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bbeb8bdaa7mr36367975e9.10.1796385955813; 
 Fri, 04 Dec 2026 04:05:55 -0800 (PST)
Received: from [192.168.0.13] ([178.233.26.179])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8aadsm5054266f8f.18.2026.12.04.04.05.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 04:05:54 -0800 (PST)
Message-ID: <12945500-1533-490e-a98d-fdae8475f848@gmail.com>
Date: Fri, 4 Dec 2026 15:05:52 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: Add David as a binman maintainer
To: David Lechner <dlechner@baylibre.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
From: Alper Nebi Yasak <alpernebiyasak@gmail.com>
Content-Language: en-US, tr, en-GB
In-Reply-To: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 2026-12-01 02:23 +03:00, David Lechner wrote:
> Add myself as a binman maintainer to help Alper with reviewing and
> picking up binman patches.
> 
> Also add a T: entry for a new binman custodian tree.
> 
> Signed-off-by: David Lechner <dlechner@baylibre.com>
> ---
> In [1], I volunteered to look after binman, so making it official.
> 
> I have proposed creating a custodians/u-boot-binman tree for this so we
> can pick up patches there and run some preliminary CI checks before
> making a pull request to Tom.
> 
> [1]: https://lore.kernel.org/u-boot/20261112-mtk-genio-binman-dtb-v1-0-65cfc9329c50@baylibre.com/t/#m36cda7ab10d5f8b54dec5066e72e24ccda53e935
> ---
>  MAINTAINERS | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 33af5ed3075..18190fdfc0e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -819,7 +819,9 @@ F:	drivers/spi/spi-aspeed-smc.c
>  
>  BINMAN
>  M:	Alper Nebi Yasak <alpernebiyasak@gmail.com>
> +M:	David Lechner <dlechner@baylibre.com>
>  S:	Maintained
> +T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-binman.git
>  F:	doc/develop/binman_tests.rst
>  F:	tools/binman/
Acked-by: Alper Nebi Yasak <alpernebiyasak@gmail.com>

Thanks!
