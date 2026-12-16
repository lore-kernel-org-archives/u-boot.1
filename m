Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F9E606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cxZGgoUE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MER8DQam
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 846F48212D;
	Wed, 16 Dec 2026 12:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6qqYFAfjNd_e; Wed, 16 Dec 2026 12:34:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC50881F4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424491;
	b=qih30wUXqMAJoLtqJxduG1b4nfkQeO5uOqGaSay9eXqKEtqrj86VEP/sAINe9jcejTKj
	 RecPMR0cEjVslWcnsXLB7YYfloCC4r6i+iVO8rqKE074ennqC4LCipsWO4nhx+0BJBta2
	 7sAVIWqWaggJomm81/u+KaIckXrqydYVuUEdulVFzkukPh6Dp5/xVLq9JNEMu2hqQ7C3M
	 mjDItfKwctCluxWoXpRPeU7m1WlQKZdoiFI7VZ4D71+o76TjrisQcXAe42HAmUyWhZIX4
	 NCtO9Fy0fajeQGEdJ38ZFRpfg16FwDseP/+AelDMarCPxpfWBbITxbyOKtV0R27305A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IAOjF5JeThOnrHGV2adr4EjD7RStcOcn+SqIh9NY3LA=;
	b=BaOQ52cCNd8GdqnAf3PLUm6vrw4xgRZxhSk96HYScCYM4DdbI7Ib5TULyV1BeMBp5pF5
	 XdeXI0vTISB3sO3DH+gyMBjYBLaLFCZeZqdcpiZrt4Tlvq6x8Tcvp0HXzreYQ6N3v8dQV
	 w8si9QhDDlDisOABDkoAdKEIZzPVvykN5pR5FFwv7kAvVkjOxUPAwYx7tqsTwKJNQ6IKs
	 ivuHoNf+2kU2GK0UNgM2K85mJgTIjk/zcPj6qvCA9IjooX8qdiIGp1dm+ETt04fh70/TU
	 p1VvgJs4YYuEnWKKz7jch0ozdvOnLHini7dT2UGnxSwDpRCK6guoKwQjSyI/LFZaSAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424491;
	bh=IAOjF5JeThOnrHGV2adr4EjD7RStcOcn+SqIh9NY3LA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cxZGgoUE6pgeHEz13DAH5vQvOJQHFe5h9586pmY5+vLHMt8Tza+30kVGg7eYESAxo
	 B+ED33XNUbxlZtCCa6nGcAhFS8XQL39FRK6DKWGjg21tDTEIwT0i5+qTOCm1fv2PAy
	 zEcldCWtjjVMrJJgQVAvxcZ7r42CLcXW820Sjq31c00A0Gc6TRy5e3rPd2lYNmLVDr
	 25GhE4Kahr81nzCN7nGmMa5dAHWDlybK2g/mnDGcOW1UgxusgL8IBOXILU6N62QTU6
	 5HRrUBb8h7i3a+6yjKGWCqShlDSVu4TaOjmKBl+YfTy071a/0xROnRgBHiobJNJrHz
	 vzvHsHXgm26OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC50881F4E;
	Wed, 16 Dec 2026 12:34:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BAF0F4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACF5040BE4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tlp_I1wW4vy5 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 11DD640BC6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MER8DQam
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 11DD640BC6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:34:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F27462796;
 Wed, 16 Dec 2026 12:34:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6081F00936;
 Wed, 16 Dec 2026 12:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797424484;
 bh=IAOjF5JeThOnrHGV2adr4EjD7RStcOcn+SqIh9NY3LA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=MER8DQampVvxUaSMrSlazQjUmSWkJrN73WRy2XX64X8Dur7YpaYPosd2xhIoLWAUk
 VM5PvXZf36FIMaYdYzDmXBwX3Y3oJ91J0cTrE16nQBtcO+B3YZLDuyJzc+nDfBAArh
 PA95SDM/E22wbJUud+h2Hc5s8YTL2GF34jiaTiQ18yeqM+H8BmhwILZ1wHJLKS65iy
 s+6MC+7Rblab3nV+KqIP1ve2bi8I3YmNk7T3luUQfOPzfXu27ve+dzQeFmIu7YkZ0P
 fmxxV5ra31h1JwUIix83CnQtLnIcEDh/9VtjLByHAP/aEH/PWfZ0/RYqKRDlVHntuF
 BRLsOxE8jac2A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] board: qualcomm: add Volume Down fastboot shortcut
From: Sumit Garg <sumit.garg@kernel.org>
To: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, 
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261120140706.3184114-1-gopinath.sekar@oss.qualcomm.com>
References: <20261120140706.3184114-1-gopinath.sekar@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:04:33 +0530
Message-Id: <179742447347.2855751.12268858873072367423.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=916;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=UQ0tWl+j/VF4WIfovzvuiGDVd1f0gyCrCQ50uAoKyIM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVWqPPuB3fJvcjcsWCGY7nOlZvsLf2OJ/3w4uJ8VL63
 h22+2Led5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBElN4y/BWPXTL33tMbU+4k
 Klyuv7n5xiqp1OzgZWsecYZ2HX86c5U0I8OrLn+u1wtytOZ51LRdDo0UEP30s0l9/dVmy4Op+R6
 7JzAAAA==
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-20 19:37 +0530, Gopinath Sekar wrote:
> Map the Volume Down button to the fastboot command. On platforms where
> the key is configured through the PON RESIN button node in the device
> tree, holding Volume Down during U-Boot startup enters fastboot mode.
> 
> Signed-off-by: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
> ---
>  board/qualcomm/default.env | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

> 
> diff --git a/board/qualcomm/default.env b/board/qualcomm/default.env
> index 4f5d3854501..b7b3388d62c 100644
> --- a/board/qualcomm/default.env
> +++ b/board/qualcomm/default.env
> @@ -8,3 +8,5 @@ bootmenu_1=Enable fastboot mode=run fastboot
>  bootmenu_2=Reset device=reset
>  menucmd=bootmenu
>  bootcmd=run do_boot
> +button_cmd_0_name=Volume Down
> +button_cmd_0=run fastboot
> -- 
> 2.34.1
> 
> 
> 


