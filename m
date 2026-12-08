Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317B7606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 07:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZZpbI7Zv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c+mzXiMn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BEDBD60A81;
	Tue,  8 Dec 2026 07:25:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id diyEpV3xHwBv; Tue,  8 Dec 2026 07:25:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0B3760633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796714733;
	b=blMQHuWdRZn3H3muW0TvYdtOEXFvpvKifFWIcOEO9OaayGVpLf3q1V1BVVvwO9NCb6o5
	 dJSctq8RiHjWkjK+3guu0uw1e8Bf9Aj29motuSLGJQnj/aU8OG6tHNad74feELdboe0Yk
	 iAPQiV1TQYjOzHJPiwVnpZlugRSWI+RqzNmLnp2mxzRUNpwXvxT20CztFAsIz03H7tBfq
	 CPpRlbEWUC5V50SU0zotIiMcba8poOqMNuwnbXo1FqFK0U1k6ogutIrFDPwGCnzh9QKEv
	 kpcedKsYP5Ng0gO6NVhOUxUC2XyLNKQ2bFhdb+l2oth0hT8a5KJpTO+C1JaFF7IFzDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796714733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DfH76+v/LolARmYF7q24i2+4vf/A8Ipk49mUBX/yV7Q=;
	b=aQwi4eJ/bh2TEB2QAUixgo/31C8uqflaqMr2tXxoc9k78D16uQgCIjnm80HIh8BeGv2S
	 lbIq07iozBbrUEkg7PVGjpCAMw5nZr3oIto6PSuNCi42XOpYcdqVtDg6/Z4SAPmCSsnU7
	 BtSN3VTY+Bc0wj3Gs+qq8/Fki5GuI8M9U6RfqH0LQ+ZR9RkE8JxQZ8dpoBlr7LbnkFeEe
	 nyytpmTJ35B7ARcnWr++pZVfUcCi/QUBxxMamtiazIGjSCewbIqRfXJky35xjo1uTLWor
	 60CCaljDuSkI3es9DR6VWXiA/CQkXrX0o+VdyLHhraU7YhCsvniCYBDIgorwhMwlUow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796714733;
	bh=DfH76+v/LolARmYF7q24i2+4vf/A8Ipk49mUBX/yV7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZZpbI7Zv6lyn+xkOtyK4j4owzJ2E9DbrROz+/mvGtXyT/77IdSkoej7VKnF66z2pn
	 6HfwYIgtoRH2frKrNPObFHEKGaTtXT8fB1rpTtGuxNUAhXCq50ZeOXJi2uvrNLswOg
	 /WznsNtyVyMXAkc5amC2e7O9Ls9Pji2vG7UTV0SW7EuDtAe6ZIA+0B4P4HQBWLAzqL
	 bsLkAKYsDdWEYwxxYPv4I05PF++kPqSYgqeYNUpbzF4LwwOrofmjtUGlJcC07+UiwS
	 4epSSbYdqhoGnJUakvQerhrLW/Kh+iHYuBiIQflPfF5k407J8cQivsHOBmiE6vEt6M
	 zv532waiPHh2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0B3760633;
	Tue,  8 Dec 2026 07:25:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50AFB2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:25:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4277A400B5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W9MapDyAw0kN for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 07:25:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2804A40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=ccaione@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=c+mzXiMn
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2804A40087
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:25:29 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso40386835e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 23:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796714727; x=1797319527;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DfH76+v/LolARmYF7q24i2+4vf/A8Ipk49mUBX/yV7Q=;
 b=c+mzXiMnWByDqvSf+kdcOE2IHMKS9BN7UFfloQXs/f0LHsp9VLB+aIdp/2aSSk8Z+s
 9wmQGlYsClOzqrMGZAL2+a4hem4anQc3ZwjztdpgJi3EnVDQiNkG0HBAaX3jteWDrWPj
 Qu+fsraRThZfRq+fzDqeN0IB9M5hB97I+n7aJWKD7pthc+ETGFuiT2fGDBvKU1gOQDjp
 M3rrraR9vFwcFsM4B7D35m1ZBO4tMM9Qk/iRMk0KjnncxV8vQzZUjY8Qtrybx8y/MMR2
 fPpDykyyVNQjyh3Hx1S8mGTc2C8E8Mkth2NXID35bkyAh0wz+ETqXdw5tev1Y82IL5QX
 UXYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796714727; x=1797319527;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DfH76+v/LolARmYF7q24i2+4vf/A8Ipk49mUBX/yV7Q=;
 b=HqTvdvYu47DQszYAY9Mvt0K57Ez0qbmHeWWhaq7dqNpkBq6xMihvdky9Fq0bBJQc0C
 SOTPPeVmqVxM9awUPl5q5HP/VHIrZMAQBVikEEh4NOix/crojMiy8xr3FlXEMgqxhzeq
 B5zHcfRB5sYfwfFha5sXLR+AvymA1s6E6VWydqAXe0XZSa668mg2SSpTJhbNRT2hIaRK
 M4KuYjMRXztmQM38C+CT+BhMEf58ox+6bcDaeo2NnFSvJBZmk8DE3Q6g8BhVj7BepAXP
 gqzhTj9a7RYVHde6EdUMViJRxJCWO5fREoQysDevbRFc7K4942oYmRJiADX/4F5cTteX
 wSdw==
X-Forwarded-Encrypted: i=1;
 AL+hErFO+fv7L5kUVZzwAsy+ta/vMp9WJ81ryaK6V91mSE8mApD/hPYXPByK6kIckw2SYwLvSW30vCo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+bPc/XDRNr84JU2rewCSqjjKjH8hB+7GqFAP1y6GEHxMnU4Lkd
 gp0G/d01WSUrihDTQ7Lmp0KJM4Z9YTawEYQVocC8ukXIGcmikTB4Ljd8PxxqRrF/thU=
X-Gm-Gg: AZFdTZcn0GmI0gHeAmi991BR7/PAq6c98oDGoH7T66Wsfq06TLqTDelDbNeFrVe6eKi
 TOfY8BuwG5yiknhjoWp4jMITJ3I8v4uNVOK4gVrk5Dhzyv84mpRutAfJEQ51O3+8Pk7Yuvs6aHE
 OQnC3u11EXeSLBi9lUmBTbnLPcWz+2a3GH/nP9tiVm5iYAt+B8CP5IW8BlE6zXKlXMXpKDJpNHv
 4MEomnMi85XKr9sEVGk/Vy52f7g2gkqc+ShFMGFnhuUtO8NA1eWRuix6iaw/5XwxNKO8WEVXNPs
 zqXIqa0nNV8UhG723bCcffvZ+N2Pk/0f6VKKqF3QyWdHDSsymbd+QYqbH4vacRp3509z0kI5xvT
 bv5f4JNK4InDVElGEsBd+OQ2SgRgsBWwc/0Nx5n2wPOA1aFHGzmingPkMVAj4xEhBhFhEOqtFVk
 ILtCwYlNSGxFMIPfdydE4q6Ft0+ntbEy3qmKbgade1syse2f4xDBTU9rHbgXSs1Hi/RUjZdUVX2
 GU8jNyjqt00E6dr1VWsYxRJBOA561MS2v2oDohmp8BbXfEvVE0IsS58Kea1HpBNYUr9qlPkVpCX
 S9v2EuRqn1A8GqfrS5UmaJgzf5kZGsjGEVRPvv5MggZ9x1hy1UoJ3OtIpfCZNZrutGkOrceILBY
 ysML0TVa7nUwzvwnRpaH6MqK7QvwLT7JRDfETr1ADHICxpYxwu2I=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id
 5b1f17b1804b1-4bbfb139c57mr122037155e9.7.1796714727265; 
 Mon, 07 Dec 2026 23:25:27 -0800 (PST)
Received: from macbook.tail959722.ts.net
 (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17340187dsm29382223f8f.27.2026.12.07.23.25.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 23:25:26 -0800 (PST)
Date: Tue, 8 Dec 2026 08:25:25 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>, 
 Jens Wiklander <jenswi@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Jan Kiszka <jan.kiszka@siemens.com>, James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker <jbx6244@gmail.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH v2 0/7] Enable UFS RPMB-backed OP-TEE secure storage on
 Genio 720
Message-ID: <axewidmE3uxRvFvG@macbook.tail959722.ts.net>
References: <20261116-genio720-ufs-rpmb-minimal-v2-0-b64eefcfb0f6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-genio720-ufs-rpmb-minimal-v2-0-b64eefcfb0f6@baylibre.com>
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 21:45:03 +0100, Carlo Caione wrote:
> This series enables UFS RPMB-backed OP-TEE secure storage on Genio 720.
> The goal is to support pre-OS services such as EFI variable storage with
> the same RPMB device identity used under Linux.
> 
> The platform also needs the OP-TEE UFS read fixes [1] and MT8391
> platform and hardware-key support [2].
> 
> [1] https://github.com/OP-TEE/optee_os/pull/8238
> [2] https://github.com/OP-TEE/optee_os/pull/8242

Hello,
the OP-TEE part of this work was fully merged already, so the U-Boot
side of things is the only missing part.

So, gentle ping on the whole series.

Thanks,

--
Carlo Caione
