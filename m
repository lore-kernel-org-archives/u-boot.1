Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F374606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s5KWZeSC;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IJNe+Om4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFA4D82260;
	Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ze5xxZ7IPk3o; Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 103EA82257
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433195;
	b=fvBm4Br3+aiz5kWvUHs9HSH1kqQ/FevmwFo8UhD51juqizmrtMnIIuaVN4eFfzpWEpYs
	 u3IVWm1UznhfprrGLMLReux7fyAE4h4Ii0PrKSwLKUbUdFcSjeoFxqNg/bDoD2T3NV0Nn
	 YyE+heyTaBFWNakylsIyMLeoHtYiv2f47ZC8/obOxyD8t9ezsLzsuJR/lFsqxHnaHPDJZ
	 etMWOIzFu50/pIlnIhYFDjG0Pnd3Nq3Aktht+RKKXGBn90ZXytAAL/XIpiKP53I3qo1pf
	 ebg4MbgfA4nQbcFLqrDh0L5ebJkYl0st2+SiNXFHcbaTBb4zylabVQyRu9ebKmzK+qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8gUJAzmxvLWfemDU9VfKhIJTe4C4nwm++REzi5mUhY4=;
	b=OodgWnqERvCBKV5XN+WHc/dUR+4CT23auxf4NHR48goC5077kaBd0ZqjaW6OZEQr9Rxf
	 LFrA1vYr2VE9yxEyb9wJslYmempJ5An/0EPnPRj5Igk0vG/1gk8EomAaNvNFfZ0R/fUEb
	 xcO96g0KjsjKRck4quVmBhmTqk5f6U4IdYGIEWkdi1BcKW3bNDZUmTHvCTOmyHtrV7x0K
	 T25qWAvNxpgtRnfqOt+HL4OFYK0UsHxuQgZTdqtxU4D2vz5SuNSfirT3WHaSrZNJvhtEG
	 Z4dalhfyCYc+ceU/MPtAaSpFE0XO5Di24Reto4VYe5mlgzNvVz/cs6Qr3bdWmhobXug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433195;
	bh=8gUJAzmxvLWfemDU9VfKhIJTe4C4nwm++REzi5mUhY4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s5KWZeSCStNQMaNLMoaW6la0yNA0Rl2E8rSEPROkMqvxLjuE0Z2mcLx7eq+eRE/lR
	 AXQK2XdOuVqLyiQ5KzGyN0Cuq4z1RIq0V8k+lMG026XA93U6kuEFvIUB6XhQ9WLPSK
	 I0jhx/qNOkuQoouYox5FYkpIjv9+wAKcveZKxedDPaD41fcO10tsbaQ2FJpTGWhE7Z
	 A4VufSvUp3ltX9AAZYEEn2mVCXEg48+m6+YqOGMBUu0fygMdCC2sjG100Tw1tcamVG
	 L6gICt2u1u77tDhdOJB1TU+ZoEebWNsOKfdnhgtkPQybgUvw9hX4oLWmIjhnWO1PrB
	 fNR7OPNu+Kn3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 103EA82257;
	Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 655881BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56BC740F1C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozH7zBwHk0Lu for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E279040F37
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=IJNe+Om4
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E279040F37
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:52 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so14580945e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797433191; x=1798037991;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8gUJAzmxvLWfemDU9VfKhIJTe4C4nwm++REzi5mUhY4=;
 b=IJNe+Om4mUI/snHFkL5vD9kH1ej8M1gNK/oOFAJ0RildsDH0qMtIKxqGncYwQdNGQD
 /XMbrgEmKGDkemWBupmJcmv0+ck4F5UA9P4KTYWmaPHh/l7KE2RMNLOmmzpbP6srJlC8
 yNKUUva8W/3InI0yY61XNeMEvP9j4EHDfCS96TzmjAJs8v2x80MZWUnEMSeHaJtHbf+e
 d9p95En5aQ1WJeLkPe1x/SxGrWX1CUjtAcgzTb7StILlqMjRFGmLZitYkHV06fnY6Tqi
 Y+67C3bhQXcK5H70GzDqjrCml1X3/0a+fACq2TYyDWD1b47xxrsMj+541WC7omCX+hFv
 f7sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433191; x=1798037991;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8gUJAzmxvLWfemDU9VfKhIJTe4C4nwm++REzi5mUhY4=;
 b=GtUm30WHhhxX4CabIMJ3VtOW4WhDPPtPlPd1jqL7kB/OsFYdAuq8b7WPxpPUxolKjF
 B4IaytAx4bDTRiUinw8lRAjWCZZdhyswK5Xy9DMX0948teWTrDkgReErBVqmSyTcWoMk
 EgSwNnnFVsfHnB9erVlzJnePm2qHrW4NjZyZnJdeDTRS7Wx227dezGpD64frFfVxTB+Y
 z/LKhAvlz62EIEMD+Odzd5elwLVPYrEdv2xG2mASj32QZs3MwOfqOoySQrpNEtNY4Xtu
 SGUqbVEE1VIhjyIb/qbAvEM04Jp7Cqz6DBbXCEtzz88uPXmANWI+XGI572UkG7OTunhq
 hFpg==
X-Gm-Message-State: AB4q+uFSGbxvOGUU+41TsngkigPW+c+Z5FpDz71u5hvUO/0EN5TQ1IZY
 wM382Ml/YG+2muJqoCR+oThF+AUfYR+eWrJ1hI8dacUhh8bknkYPUO7WzM3B+G3V4Hk=
X-Gm-Gg: AZFdTZc8HWtTgd3A0elFKJjKHVUEndYVAMx13wtigmqDr7/MXtJ4c8oeVlFnRwMICEc
 E9bop4IJUV/9VGaJcKHCHrUHGbaGmTbqigfSm4qN84NEqC4IPtbZ1V+2Ue58vkmR3CXqdm0ZzWd
 rlxLNjfclxgYCNNhx44etsFtaEKvsaymA9pmHat1OEvlau6sYv1/Rzr6ZiN4GnAvI0Qkoqi/h8H
 ZbRO0qmBIoJfXBJlfceBPg/RoMDYPZjZFcr33HB8sVFgFT9gqUYzgLHosUnB6SH8BQG9InnZc3+
 ZUvU0OX05bqAV/a/vmJdKJacYdA4tmtpuqtWOCzTzPmj0WKQEZ3Rc9F+stlBE0lePBEAgKn560m
 eHrIoU6gD6kxy/nQoXrThn53zdpw8ke/WwKkbiAkNXxpCyXC5Sz/CwR+Dr+pUKYjoMy1ypTqmfF
 OSpndwnxlA8ZUVZQcbHFGXbYz5vZwXokYBU55kDkdQG5tQNjnF6uv/XqpG2Z4mEAE56YIkMe3Bm
 OpN2Q9K/ABb4HEVz8QZxbW+Zmvwr+EzVB277x9vjFpNpLG31TJL0uR2P6C5MQnOxm6jq+QlvYJe
 ep9Wm3b7Va0qyLBL+ZmFPDMgJd+ll5yNyNqeYUWrF3abXxK5Lo5Cv54G9hLaoNN45/WPQPo=
X-Received: by 2002:a05:600c:8b2a:b0:4bd:813f:5585 with SMTP id
 5b1f17b1804b1-4bd936bf315mr55316035e9.6.1797433190392; 
 Wed, 16 Dec 2026 06:59:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm113169585e9.7.2026.12.16.06.59.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:59:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Julien Stephan <jstephan@baylibre.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
Subject: Re: (subset) [PATCH v3 0/6] Add UFS support for the SpacemiT K3
 Pico-ITX
Message-Id: <179743318957.2383476.5479750555327460363.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:59:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 11 Dec 2026 11:11:27 +0100, Julien Stephan wrote:
> This series adds support for the UFS host controller of the SpacemiT K3
> SoC and enables it on the Pico-ITX board.
> 
> The driver is a port of the Linux driver from Yixun Lan, currently under
> review ("Add UFS Host driver support for SpacemiT K3", v10 [1]). As U-Boot
> has no hook around the power mode change, which the K3 needs to tune its
> M-PHY, a pwr_change_notify() op is added to the UFS core.
> The UFS reference clock, missing from the K3 clock driver, is added too.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs (u-boot-ufs-next)

[2/6] ufs: add a power mode change notify hook
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/2268ed93705caa5432ac092c0c38f9c4e6b96172
[3/6] ufs: unipro: add HS gear sync length PHY adapter attributes
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/8168b815d65e17627bf778318ba16721ff2ec323
[4/6] ufs: add SpacemiT K3 UFS host controller driver
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/badcc1faf5c2a8b4934702895aad43ba20369c76

-- 
Neil

