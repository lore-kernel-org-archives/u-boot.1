Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B84606A336
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AINznieI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n0i+xu+V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F10E60B15;
	Tue,  8 Dec 2026 20:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QOh5N21rMCZo; Tue,  8 Dec 2026 20:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8600560B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761165;
	b=nkG157dLzZq+PU0AGf4T1FksQlApQoTeGKCNxZgVgerpHJ0y+h1/P7CpjgHtuOnxGV7F
	 etwic6u1j/AUO43qK6bIh3rMNyof0+w0L11X2LySOW41LCqEjamP8G7Nz1qtizdhvGKr9
	 m8pFFT5ZrOUh7yUd1Lt48wGtzqe5hWvLmmu1/Z0asFn4ak3kxlyM9sOuOmAtAu2bgLWac
	 TnMrxQk7Qe99dwDMSnxM21w5jzXrWZpXMa2uBdxVzTmVgkHFuYrPS0AyhDo5vF6Du8co9
	 2JpFWGGJH3Y/UTCHFZedNPddLz2nTVBveg5ikVFdR4EN/oq/WfwVAJ5+qbnG76YXSzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DUkM5SQBdAZe7zDHKhOB7Qk3t1KTfgec8v/0dL6+CZk=;
	b=Nax8PGamZjCEIVZj3rMwTotU+e6VYTmxdNe6CRQoAbckvnng99O03w4ChHG9PD4kQgLi
	 ijwWuqBRayPfnkhwirbL8++ECHfc4rcS2fMm7P143TSbLi1CdNyK964yBX+NTSzHfnHtl
	 q4lLQVflk4XNeEfzpVACGpd6T1pkbGf6RCV9S33k4eIb8pWUVUWW0HbThlEpQElvuiKwb
	 X+LE28rLHUeEoA524Jgwmp+uBVEX3v8msgaDe7KiPaGnuNrS7UcX2/Y/VdGBuYy4VzzPL
	 vkL64mIeRP2A7l/dZI0WCyiHTSgzasXvMninEL9sMeR9V5yAmvbVRGlcODaZxdLk9BQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761165;
	bh=DUkM5SQBdAZe7zDHKhOB7Qk3t1KTfgec8v/0dL6+CZk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AINznieIzg5xdMV11op/snTZXCTcfM1u7JfwcEN5eK9vzrqxrD1Ycz2OX71qU7oNy
	 typh7oR8izwdqoiOH/7A16pNPjfMk3T1F/xjSSabYsH6D9Kx99KRkLZVt6Rp9yEqUD
	 hsAU69PZaEN/P2XenfpA7+6Cicdv5ktFTzRAgAC/tHNOFe/MkaQuorKIYuLoji6bHW
	 UVysX+8ZKt8UlmEZN2Q6JaEUFw0G0khBbQeO1QhhOD1NoN2EIMo2QHJQ9QkZW0gDZV
	 G2ByU5meWhNGyJ4+7Pk4DXHBwniWXNG1sB1uXaMSD/jDh4AKZEh6XPoUR2/tjOLoBL
	 2NvDZ6oQteWTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8600560B13;
	Tue,  8 Dec 2026 20:19:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E24E2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3FF27405B6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7oA51utsow7i for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5B9A94005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=n0i+xu+V
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B9A94005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so1216345e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761150; x=1797365950;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DUkM5SQBdAZe7zDHKhOB7Qk3t1KTfgec8v/0dL6+CZk=;
 b=n0i+xu+VTncE9/tDRrEHQRjkFxUa6RLKkGyLJKDWp2V45N7atH/CWZ6k+nftJW25A3
 8TDhu+nBNC4EdbQRjQqjhDtY7zTeEHRWPLZrcErKmNGhevENsTWw5qno3hGKgUm7O/N4
 yj784pgjCfhKWVi/7pPLrn7s6AbToMd+BB62EjvzJvlV695yAB3f1ZiAsJ5w1y6rZE95
 MHh0DiFh8MbAECkjhqnAL89NScVmwIB22J/WrK2TeHQ1UuzNGKb353N6BWZK3ApBRpM6
 bPuthCkb5r4L5EX9TYLjNHzq6NipmFkN56AbUO0fuX+pBqJOutfA12KQgzrlbw9PhZGB
 eDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761150; x=1797365950;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DUkM5SQBdAZe7zDHKhOB7Qk3t1KTfgec8v/0dL6+CZk=;
 b=Kaah23K0oL0wsREsNuExn+S8EF5booGkCzmu42qWeanREzOZjU9izljejz2TgGBCAA
 B67/YexfMjqTn91WVuYbtPk4vi8cMoNPhtrezOdcz40noXMnk1GxP94kiNreue532sLf
 Q/2dffFvRFmGfMOGlRacPCZWaCg0l02br3DA/BV1OYoL0t+ncLTKM2Sl2fjmcLTJBlkZ
 IFhhYV7J1VEtUPMQnbNhOUM95+MWEF4bGIkX52pM8zmTofbnZLpbwSZ1TDEbHeoPlafw
 b02RUvuZaniVMm+XSTEzACSHJp3jq0oTl6TNgco0G1/yWbyRXG8sjkCpC25eBKhBHcyh
 ME4A==
X-Gm-Message-State: APuU4Z9JpMvgi0qdLOS3LNWl3t8fZvhglxqklnAE5LZi+eZYrSK7SD0J
 ml1sDgPd0viidciXI5ITiAg19jG+iF90SGmUqr+A8BxgEdKcjKPWnrHmVwTpaqQgrMo=
X-Gm-Gg: AZFdTZcJnpmLTkEDQUVeQWlpMQzJqw775j95KolcbGSMOSoia9DN4v3MvCVTaYmKFiI
 jUjYyKBHG7dsuZ7n6QqwpBDKi5W57t/+WBbB7W2rpLLWQC/djl/cUx8rOmMNUroXALN/GTpUdAu
 +MxEIPTUgJRF83b3DnyIx0i2w5BrJCXquvLKgmVdu4x9LUjHvWNerz/kSXEvFdbol9b3Zwhxhlo
 NToYRzyGELVd+gZjFZ48ZkSLppOkanRy2Sega/XhPklN7Fb0+a38l9VugRzkgZ+vRgOgm2P5uPc
 QFtbBXQh/v12KREOo3fNpk3z1E3apuCul5j4PoUidHpKeV6qi9WtkmQD/JYLnrMcLakhIXrbk74
 P9fdQfYCYlS1l43eq+riW7T222k5tYPhp7/K8svnjRxd9YPOrEMvT3uoZn+1z7rMcyFxREQcR4J
 qL5SUP2jk5uUgLTxmzitvOu33ylXI2toEedZl0FCvNa/uZazTi/Cl8XcLViDlzjDeAS1SsMDDbH
 tzqVECzIRH/hUFN5M5wctBSDjN44YCnXr5EK4XVNCRU+UXQnQr0UjX+H7FV7GkHrA2GvuXMrv60
 zL6s7o0vg7FAe/YwIN5YH6L5vQFpfiMZLXP+4aAlPFzozxyR6nI=
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id
 5b1f17b1804b1-4bc0eccb793mr12903225e9.4.1796761149994; 
 Tue, 08 Dec 2026 12:19:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 10/13] riscv: dts: spacemit: k1: Retain GPIO and
 pinctrl nodes in SPL
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-11-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-11-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114180.720960.2644799393320135959.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=642;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=MMITN6wn+AfXHFXfIbWx+0iy1C1xDo1VSeBR2YXLN+A=;
 b=ziznIO1qUwi7ifmvB/C+Y44wLfNhGr5rf6yb7kv/OANLNaZMNIEeoacDvu6fRvhvuq91a931Q
 Sk6deSIsu7aCuwnFDEHXS70Fa9P8tbwG5Q5mHausXWmdOR8PvZTSr65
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:09 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> The GPIO and pinctrl controllers are required during early boot
> to configure pins and access GPIOs used by SPL devices.
> 
> Add bootph-pre-ram to the GPIO and pinctrl controller nodes and
> the pin configuration groups used by UART, I2C, QSPI and SDHCI.
> 
> Retain the corresponding child nodes to prevent SPL device tree
> filtering from removing the pinmux and electrical configuration
> properties.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
