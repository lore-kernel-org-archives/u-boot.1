Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E29A606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nd4Qu6F5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2LxfCkP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2EDAF81FA2;
	Tue, 15 Dec 2026 21:44:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8QBiZVNzHJDz; Tue, 15 Dec 2026 21:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3202F81F63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797371087;
	b=D6wAbEDz97ZIcUSdoifYXuM5wN4FQD8hINt8EecdkQUkvJ71199sxgcy0++RKcrIpXYt
	 UX/BYqBePBUMOfSyFcU17tqjl4S8P5zphHgm6aZqwC1iaPlYwMfxrigEl80KVUBUR7PrQ
	 tUdh+IDC2rp7u6ZEvH45AZUtxFuzdPy06DKLsnzN0KU+h0TViQkAVF3M5vUV5i7GWBxji
	 OOt+hiNT4i/7YH4IEdvd4B7VCbXmgMLlMO6o9Cf2qR6JXT15HbaDfyTo9H1KucAgciR7+
	 gAT2oIoM311EBTua+5E2AKounRsyv+1IwT5i6vSyhuNHK8CTe8ZVYjov/kFfF9ro0GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797371087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=unrlLuugHeOQPHeEjL7P/Cw59zh3Vu2WqZRtEZg1uC8=;
	b=aYpp/4s21jsi3bGZtnfEXJp7f+AIQHtoy5/oirEEJGObDP0T0EzfJ7n+Z7K4rE5y0qGo
	 RR10tdCHsAKGoUadrFEVubi0Ud38Dpv3C9Y9383M2+sepH5uE9K5clOZ+LCjAZTVMrfrh
	 ppfqWtA+i4AX2/5aOvrZKhNWHxTpssRucaHlN2YmSxoTz+zdux5ZeapOirZn/ExJGgfhR
	 RkXOD1Ay+saNyjuiHA0Dyq/+DH7wqdLXytnfF1L8cszGQoYTKqiXU2hyY8Q26Op474yqt
	 Vm1YH5UG+pwZnIl8qRz+9kB/cPHoTI7cuWPMg/o3wQIOfFzPCuriAbvBu3tTPkEKIdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797371087;
	bh=unrlLuugHeOQPHeEjL7P/Cw59zh3Vu2WqZRtEZg1uC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nd4Qu6F5sIiIwqCrUx/DhWfIfGQXKUFYZSdelHdJvCSqjn+cjDxzoJTCSrNgieMyQ
	 3XUqVIi10yZz/J9av0vLQxGyTAxaDSGB3TGI4UJQoNKEd4fm/x3Wig7bW08IRAlSjq
	 NSvTkbv7JKamc51mkGiB27To1JSbR1DEqe3iWCrrXmtTZjRscWPpJkSZRSwiXA+0Gr
	 aupKQpAjDq9s5L3uly8nKxYxn4gecJ0kKD36M60FHhqwdcNnJDya4yrojumYfRfQNY
	 VrF3f5Vc7goH5mhim12a+8jc1GEvi7Si4SXBz/8BwwYzI4KXmj2a6EoXfNVJtEQfp1
	 0y+V1gudiUMYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3202F81F63;
	Tue, 15 Dec 2026 21:44:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 42A154AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:44:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3FE3F40DA9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MpMzgvdtdkWu for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 611F840C12
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=P2LxfCkP
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 611F840C12
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:44:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D852641E44;
 Tue, 15 Dec 2026 21:44:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A441F00936;
 Tue, 15 Dec 2026 21:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371082;
 bh=unrlLuugHeOQPHeEjL7P/Cw59zh3Vu2WqZRtEZg1uC8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=P2LxfCkPyHBMkapOZ/RO181BWyzmd3Yl756IlHbThAYeOuSWT3rrrcOnhm+lXWyGN
 YiiE2qEPX+DQ0AsNJYFgVEv7IrAX0vp++AXINTboCDSgL9SfgJYnasPnKU3fiz7XMm
 FqxIziZkWQo3spTZG1ZIzXaw4lqGVP0t/ozDLxtjWPkZcC9gY97wAyIpq8FFZeZd42
 6lWksinggmNTsJYSZPnqzO+swDrx1VpIB8QtsM2yT/0DcSNfCgJBcvzItxFAcGIGIu
 v8VGJ1aanOJEwvxYhIu3hvBpYvEfP0NHYVjP4sPA6g8+oUQJ/LlzNPsFI5azBQ/2cq
 CUJvA3FSKiv8g==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org,
	Guodong Xu <guodong.xu@linux.dev>
Cc: Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>, Marek Vasut <marex@nabladev.com>
Subject: Re: [PATCH] .mailmap: Add entry for Guodong Xu
Date: Tue, 15 Dec 2026 21:44:38 +0000
Message-ID: <179737090476.931985.4261680399359950056.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213-mailmap-guodong-xu-v1-1-6b8466c89dce@linux.dev>
References: <20261213-mailmap-guodong-xu-v1-1-6b8466c89dce@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 21:31:25 -0500, Guodong Xu wrote:
> Use my linux.dev address for U-Boot correspondence, including for
> contributions made with my RISCstar address, which no longer receives
> mail. It is not tied to a personal or employer mailbox.

Queued in SpacemiT Custodian tree at 'for-main' branch, thanks!
(with slightly edit the commit message)

[1/1] .mailmap: Add entry for Guodong Xu
      commit bded3e8243966bcc951a22488e70abb224de9a7b

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
