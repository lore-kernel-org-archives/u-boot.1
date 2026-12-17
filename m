Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B1606A32C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BmH98PSG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6wsjIdq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47C6D60B6C;
	Thu, 17 Dec 2026 07:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0taGq43qHYD; Thu, 17 Dec 2026 07:50:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9096760B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493826;
	b=IiUqlY1qGXRQ3Rk1yFFRuJGTVTZ2Lw5Nh7qNYDitXuWUuQCFK2JhVCrKtp/XtnxtOorR
	 91xveNuQhsEh1fjdUT6kAo1IsUME35hpdkLroe4VK/H6GVNDPnK6TtCx6oF2RaaeRqVzt
	 zEq2CMSdsoVmh6v4IfqierQ7/gTgk3YiP2ArpvRymjtLQd/bFxu5t8leAEKHog3HzXqXO
	 ygs+I00R/dt11zduv+8DkDRaXUKUGLJbk0h+62b8ho/Z3gQcQGA6VKs28upYRLcrCT3en
	 HK7esNQDickTvPTxYm9XfCW9CJXpKoF50EwF4MiavtswxwPAU0Gc5BUjKSHclOWgeKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mSnQdXrAj6ppE9BWBAudnyqlJ1XjFx8k+oBMcBjmfaQ=;
	b=T85FBfkBuq/z0tAQ7hkb9mMGHGBpo4CahyPHsB1s8cmaBpzJSV0/odDqFQHfR5KSsFFD
	 KzVvE7plX/K0rXkFrPO26M3moZ0s9rcaojOKHnKIhy7KDWE8TuR6VLUqF2kVaSFyBgZI/
	 q1+jncISHPNMFyt6xttmhALb3JZTo6fVuEG88ZFHz77QVEfbKveE7aK6SFDTQK5k6pYfD
	 CicrKp9dl1jd+Dlwz3dxuHZmjJ9eonPGmhFhZQaq+NlWZ+0J0hj3z+12q7XmS5b+DPvat
	 paM/za9qg+w9m2GIQhNtLAiJFAeQLhKtMhSHnNRyEyn/xXGGWYbC3/l5vTdIieoG8eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6wsjIdq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493826;
	bh=mSnQdXrAj6ppE9BWBAudnyqlJ1XjFx8k+oBMcBjmfaQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BmH98PSGIHStn27DRPPwC7Vq4lPzA62wEsTDX0e5FThVt2EwjnzFcq3yOKuvsMcnJ
	 c9G1ZcqBsyjnaoX+B+LuhsUwv/JM+vvUfrRXmXIfOfXMsT8IEE8Ep7/f20D8x8eA1H
	 7dwHjnGZM4WYKUg/pwENbrxvF77DFYo2awonKs4XMf1LOl0cGMgqzES42U0j+z/OpP
	 NhaFionIoEjSDjz5lCH5eg5GSSb1gsdrD10DJR3IrF0g2AwO/3wzEpNEbAbRa7dksk
	 AP9iTyUaHnbqKOL1MYdneINxQ9HIofcG5wgJxiXLivU1BysPiK0oJTRasavoHCQhH8
	 o3okn/mx9Mb7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9096760B3C;
	Thu, 17 Dec 2026 07:50:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EC89D75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:50:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2AB960B3C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JrqEt5mMhd7j for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:50:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F93760B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=i6wsjIdq
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1F93760B36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:50:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E6A86156C;
 Thu, 17 Dec 2026 07:50:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EE91F00936;
 Thu, 17 Dec 2026 07:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493823;
 bh=mSnQdXrAj6ppE9BWBAudnyqlJ1XjFx8k+oBMcBjmfaQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=i6wsjIdqIVsrWrDQfifJzqSXqUJnovWNLtzvUwQTwA/oP39vS+LCkDDx1ezwG36JQ
 ak3BXfnIstoqTKiegUBlw1AR9T+RURkoNMMzN6Hknp5bOr7gbpEDvizduF+C0fxBCr
 /tw+rrEjQHdht+7S0nphqRDgMr0UoaAK0wGtBOVaOBYObiaPH9m1ykjuvOAT0KS+l8
 XxON+roDcJLKWinKkEiqJn9TQg6xxU5Y5AmLwHEyXnEvGeCoTBbSm0KD/zBlBgw5yU
 rpfdTdhy780m+2kvSBQlzBjaE/uCMFxBf7fUlfT5aOul9Q7no2UaOhBHrwRDJS11Sj
 9c/rNqyL4RFnQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] clk: qcom: sa8775p: add USB2 clocks and GDSC
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Royyan Zahir <royzah@gmail.com>, Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261216-sa8775p-usb2-clocks-v2-1-eeb8c56add15@oss.qualcomm.com>
References: <20261216-sa8775p-usb2-clocks-v2-1-eeb8c56add15@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:20:16 +0530
Message-Id: <179749381642.26825.12794231909679186097.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=287;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Hec1peDrkNcevZU64pcQsk0Ts7DopZKZyDkBaVVV7a0=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp1hP3DqZ+Ymdn95LluyJEk1snvmKR/VahMLDlk4JD
 GhsrTPtKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgIlIODMyLGeXyHN+46J//7LI
 XJ3/G5/s5We2NuYSPNFjfigrdpHmDob/iavnblc3XD55F0/on3u3V4Sk5/fbX3SKfPf3jk3r3/R
 lTAA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add the GCC clocks and power domain needed to bring up the USB2 (HS
> only) controller.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
