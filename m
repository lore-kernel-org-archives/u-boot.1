Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB60606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GN1Gu/pi;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YkJH/sf1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34E0D40ED1;
	Fri,  4 Dec 2026 22:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ywCny8xqlDLu; Fri,  4 Dec 2026 22:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 69E9E40EA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422770;
	b=XJoI5Q9/8drOyN62snrVFQ1aV9Ia5ibdjo9SKiIVrEKWt3lw8SsrNMeaXH4TKBQ5xg6X
	 n3yBjLVFKOwqYqHsvq80bRr1w/v8mCYbHzcOAEp1h+ZRxhzOJ2tu+TNqXgsrxda19Trgn
	 dBhOHjgoN5buvjen7az4UZmjZhCDUGQiTTNg6kCYYyp6SkZRNYawMcCNfWbTOknjjPbkH
	 lbQPXtzD5HMq+kVPhyn/h3PGNeHjRVKYdD0WSovcSpVy/wqBIgmqfMQUQol3Roz4tvVyJ
	 dqKKWA7n0hHeqKzAgF96nkpRPKxk4Rb5uofjZIqXaqZMRmn3FIkDFIAeVtlOxeFIQ8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NnaJlab6jBke7UxNgDIiPKkHsEBPUwBM/SZRlENaMzg=;
	b=GmMrCPqYLGVxjUw2UER+zNrNFgnojLveAFNEcr0760xE34RlEbH8aEQeHi5ceYu+t1sL
	 AnaTlk9ePTMy9Yj20xgz6rzkr/b970bKkHftF36sYUvXtFGQtrrxy6pti0yqCwNcDEbjH
	 91LL9uZzv0QOH/YAV2BzuTplSApbw7nNB9+pwzXKRvt521Nk26svFV5LmJgOb/qyggOCZ
	 reMFD/PVoIdNtDnSMzjdc7EmZN4+ILgzWdbVkQ0Ytas/4bd4x4x2z0/Smz7mdsBzFDYWg
	 pJdB+75iAytYASWYIGkuSyJnz/DMmPGUDXcIEddGSEBJwfeA+aN+Eu+CUlE87wVKvkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422770;
	bh=NnaJlab6jBke7UxNgDIiPKkHsEBPUwBM/SZRlENaMzg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GN1Gu/piFPxd+32UJiP+AuXZLp4u70H3BiF+QxhLp4XVGCU5fm6t9NFrMjrfXY/Ca
	 X6QQ/3DiGIHGxcHKz2TzX5/y38UcXnxJQ7wlRAn2feNlcNtuywTyaS/X/ZEtkOGiam
	 YclvTe5mkdN2K8I6eNYgsNyz/YvXSK0o1QAsJhq6MNMC3eFUSmGNVMk1qgvwHXBjTb
	 k9Iyp/3WXKRlllYFmUK38rezUMYcUOJVWgLyikgxAhJBzH16/QypOM9CLtfPw85C0z
	 vRVbpYbx0J4LuCWT9+njesWi8dpCCCfSygiU+berHON40J/z4U83nLZBOBrA1Y7HtP
	 wPPMeMjaI67CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69E9E40EA1;
	Fri,  4 Dec 2026 22:19:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D6599BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 739AA83C4B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-dGK_K4bNio for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B779E83C63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=YkJH/sf1
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B779E83C63
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:25 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-483d290f398so722836fac.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422764; x=1797027564;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NnaJlab6jBke7UxNgDIiPKkHsEBPUwBM/SZRlENaMzg=;
 b=YkJH/sf17EC6fd1IIomWNfgoChsHiz0ZcCYJ65QR1UQnrWabj1nCQ5bedIqxOyBai6
 PJrEfaEHUVOZteVfiDlVuL7xflMnQMz3M2nsRRDz/ot9BQGl5X3IaRDRE8l2BNjCxeXV
 eILBm/lX1FM81oj00E5/1Cc4sLRCyphB7amJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422764; x=1797027564;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NnaJlab6jBke7UxNgDIiPKkHsEBPUwBM/SZRlENaMzg=;
 b=dtDN5KQIWDqhG8EbZYDNU8v3eFUr4kXk/caXr8g6XzKl5wQvAy9DJUc9SMQiSatqXL
 z7hRQJwLWAaTzgBID+IJaeyNB6ZNR78JghbPBm8AMT0oFH0bi1D5wSm/yUV30IV9gUH1
 TyBdt+g7ryt9wTy8ppvdXW8zYaFWMezufhmyzFbgruRHq9xX4aTJ7aI4XC+lFZRSCnT2
 OwkT3yYS5v4IVyLfMnQhdG7PekJeIkMaeEh8NmAXLY5DxKR4PQ/QdB6vpxVOmI6eFmEu
 ppcpccA8cWM2yZjHd2euHhnAHqS3m/AMTMlr0VNYXk3trZzde+tVP7G/jSDOPdRi8+Mt
 kGCw==
X-Gm-Message-State: AB4q+uEb3vi4kS+8rzSTqC8gc/YTd1u4E7jFuJhydYNszay3xU9RlcMJ
 dX4PZ9gkVaxsAEgY2/pjz3COUYB9CSPokTaw99GoyBBoxgyNAxnvfk041NjROAdl+G0=
X-Gm-Gg: AZFdTZdJi/3KtxvJo5oXSAaYGTjL2u9Vd3+4C1Nyd0n7/q7LWbxXxoDny/4JzxKnWU1
 W0WXR1yfXrQHb0hociDSpS12pvXqkJJCYHzQKJZ6/hqpLz5xY0I8otLEv2Ic1dNcW5Cgx4/rS/g
 XoaKvxIvHIZsg0C1Mq3XJEks7A8iP56NQWj4Lqze0O+LXyR2ZZs7t/jNdsjfZI7a8BT5OL4sv6K
 h+HmhHKfbiCN6nCc4rsMXsob3q7jcdKz4fJ1Rh7yrlsaMWu5C3JdtmMW0lTtWXhCxR0KFUQazpf
 d//BiYU8zy/rX1UojBLYsXxbqQdzyi0iI7rTq9fUR6cZqpb0/yCubpznZk6jATUUCW6pwZA667j
 z2C2Q4XUuextU3Vg5VvTQkVD7/BdxF5PsaLkCwwom18GBRdMgYwfPfsz3enJkQ0+qZcn1vQN6lA
 gWpWqjgXdWYmNVhjGywmK6nFvjLySjNeHvMgdUGsO6MDN98PJcIOi1OZCtctKuD5M9mlewScEpJ
 tu7YjW5X9ZCMhzSET6EFB4boegZMBaaJ3qtvzdl5ZqrJEvSBNrNT3sqmrbnCMMYmnUXD3cfym1/
 YI88qsQtHNbBSOJGYKy7Tc4JX0vCYF2cHs1sIq1F4zeomNpXn+DU9HuYBBV+skXyss/1MEexoIR
 k7kwW/MkwDgrCaKIUKVLB61bz87pNo1Fxm2b+aUj36aG65lhz4cABm/df7q87Ms5nK5ApNIJmgi
 bhsUMUfsOi5aO2CtZe33diuAFtrBKM0A==
X-Received: by 2002:a05:6870:ac91:b0:471:3325:80ca with SMTP id
 586e51a60fabf-4e3d12222b6mr3841767fac.5.1796422764700; 
 Fri, 04 Dec 2026 14:19:24 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:24 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
In-Reply-To: <20261116174321.3488304-1-marek.vasut+renesas@mailbox.org>
References: <20261116174321.3488304-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] spmi: Constify driver ops
Message-Id: <179642276329.2436782.10078560686779880535.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:23 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 18:43:17 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] spmi: Constify driver ops
      commit: 8c0a9d509879aa166001a622cad6c9d67f015e00
-- 
Tom


