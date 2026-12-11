Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23F4606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cukz/iYd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxkDPES1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76B6D60ADC;
	Fri, 11 Dec 2026 13:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2EOnTTD8bzPj; Fri, 11 Dec 2026 13:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D764460AD8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994767;
	b=ooDEdXK55wSVXTGPh+gFbvF4f2ABizexx3/c5vqKe72rQLxngMpxohD45tmKfS+iwhqX
	 45NvQc02bzACrfgolW6C2BMI0u9+UVRy3Wajxy8LjlzrOquvKTOZcDExzyqFfCOxvEvSZ
	 tm14QmkN0jaoni+Xkmy4QZOxMJqv+Rnsia9DgR3zOJsPoCMNncQ+6ZjFi5S6kgd+ATtGL
	 CGIeAQclJhJlyGbt40WKcLd4Wurgm8Kw2WKvFaGNMBCryM05QfCOmxYhZDvejcUhEFkLY
	 tbdY2v3MRvJN8zasOZG3MoQMbs9xEpf6ZOVJTJuchLi8w2r3cXycb+fAgFwou1C7JDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=I88vzscKv7LlZ68bfr2uqWiM4mtAbySWnT9s6b76OF0=;
	b=mepTHydAbxOrK/lXNIBc03Ixn8ktBC22vEJdY1K9KAW4Lrg40yxvmwY8EzaR3z2WTsKp
	 284rRGE3aJn6yl7A1IYIgMmk3oWHL+bZ21g1mjUClSOJuo0sbY0mG0gAk4s9oIZQ2XzCD
	 m4W0bMM1BJeYnQlzDFcCoqIe2VCwb62/A5Ltoh4RURrE9Igzid+VqXOkaL5LYOtyagrym
	 TfThaoQ25sBnkVNftVVl/n4XFnSQ8cpnWrkGSHaVmrdaiOCRXyZhwBelVIOyi8Rru+Wjy
	 gSj8Jy9QuXf6nTTq+Jawwd8WqjsJ51bMAekeYRJ8stQPX0NVRM/BDHhh3u3l+nMjcKw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796994767;
	bh=I88vzscKv7LlZ68bfr2uqWiM4mtAbySWnT9s6b76OF0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cukz/iYdDQ8UiKb22fwPGPidQOrarZT0w8v2dRoFvVjIMWjW9czB4fkLDX1B9xWZN
	 5bIrJcRnp4/6ivreLrP8eavm6Apq26Hw4gzVB9XZs7qrXE48xSeaXzHAniDAtVdtbg
	 GHnRUpuIj+XSFrxHvO/hHGuEpgTgMYZaUs17mAimZ+lZ/EeW2+Rg88I6sY2WVzdPqW
	 j234pKkWzfZXUNLsl7uR/a3w6Mta/i6ujTiQGCMFYXUKa3ZB1CN9sTiaolWKtKY3MG
	 gHVf4t4k1UKPxGhoxaeyMvjKAUqbEHPTyU+493sFO8iqDhsVra2n1AAo8i9PUVUm5f
	 7S+G9saFxdurA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D764460AD8;
	Fri, 11 Dec 2026 13:12:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 81A982FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F7FD80E43
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TRVgCC7734OR for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:12:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6A4D80E40
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kxkDPES1
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D6A4D80E40
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D992B45E29;
 Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD3C1F00A12;
 Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796994761;
 bh=I88vzscKv7LlZ68bfr2uqWiM4mtAbySWnT9s6b76OF0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=kxkDPES1HuQKODQbyqvtBRe+8d2jR0e/It+VQ/fRqmuSO2kKw9dMtAIbeAvRpore5
 c7J7kNVSakUMYbieZ9PJW3IiM0pe5RvPOa2qBQrzNt3jwdcpUWOfZT/TUnxUdUJqSO
 G9XcyiCB0GDPB0dHgpYSoFEVZNv6kJSIw8jAe1fVLtqNDMvvRDgYkY5ey6OpVPRBls
 xEcFzGsxfSLrNUC/hI5xN/bSVHn3y2nTfcKVpl3FB0igQ8K+o4kguEM5fszZkn0Fsq
 JRdCBuWjJaKEQHhKFzmY7LfFg58h4qtKmIKF2Hg55whLvW54PNQwN75hm8r3/owPvx
 H6WeKGIZcqPKA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] usb: ci_udc: factor the endpoint flush out of
 ep_disable()
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
In-Reply-To: <20261203-bst-main-ci-udc-dequeue-flush-v1-2-7b3279b0a4f8@data-modul.com>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
 <20261203-bst-main-ci-udc-dequeue-flush-v1-2-7b3279b0a4f8@data-modul.com>
Date: Fri, 11 Dec 2026 14:12:32 +0100
Message-Id: <179699475228.502074.4418465380419365649.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=299;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=PglrvGUa4uKdFh11r9C5/5zzoWK18iwzIVpU53mjtB8=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrG/bEgRxFsd9B3Ls2kShd08PXnSz4D/OWksJpi
 scmLhVE0UmJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxv2xAAKCRAZDR20Zk4Z
 NUmVB/9OeWrUAA7wve6Qd1IBeCh9V2fZhgTsMKJqhRRXkl9+JHnH+8Eesn8Qil/YyMeQH/0/Xai
 Jh8up9TBPhCyF4ImU1zf8Q6jqe7993qnsK1CivKmU2atxbfuP4BAZMn/39ZjHuf5mmQ08khrAzo
 WWFs5wA1sCtziBKhJ/R4PKJgW7ohBAEBj07St54yzp6lNf/3XQDE4WhH1Jd9+3l0qgniD0CJ/Es
 Hz+Y6jJPDITahmXQ4kaihypbnbIFHh3ySMyeV/ZVIIzA+1ks0tWLn8Dsd2+JCIK4d34EW7H0WHh
 3VrDf9beM+ZPPC56TI2aNSzHxIXgnsbewBsv3lv0FtArnGD+
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 09:54:28 +0100, Boerge Struempfel <bstruempfel@data-modul.com> wrote:
> The next patch needs to flush an endpoint without disabling it.
> No functional change.

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
