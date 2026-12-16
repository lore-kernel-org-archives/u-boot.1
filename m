Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C407606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H/eSXbGs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhQ+/S7F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E45DE820E4;
	Wed, 16 Dec 2026 13:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXwrNQ7YTF-W; Wed, 16 Dec 2026 13:38:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5059882126
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428282;
	b=nyCwWJlsY/K+G9Baj+dLXFT/JlFf9X2nW87zpUB8gLWMrH0PFEhGPE48Tmu6f1kJdP0i
	 AeFkwRj7nTj0EtIfceu22I8jh0XkXJ/Oo+0C4XE5Q6Frz0p3zMDGNRBTtHUdgtpH953Lo
	 I5e+uwbjHwzVJy8mv9v/wMETkw+34scv98NgMBL1wKYONvle61eDpGEpUEN3slQBYRkdc
	 GmPS/poO+RXxPAG2NyYBK5fRC7BQg/i1KVhmtd3oMsRgU0zwy6v5to7o8ptgR8xdly2yG
	 vNA6ScoHkOX37W6sue6+eiP2d5Q43LBuSnAnOGZ6g+uxdMrGFy5EG0FJzeM8yHQ5e0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VyOwTty784zIwqdch+c69xA2dTPQO5IgzfQ31vNOl0M=;
	b=daqSoEkdY0EGVYuHZT/q/OFKHebbL39P+/v7kTJNYP4G19SAO+qViywoaiC7rJ44/UcE
	 UDMiozkGgpIpCqwjBtaX1kAmHoZenoMOtJGxa/r8K5YxymUUq0QAWcPb6Lxk3mrVMQfyY
	 sN7XWlTgYCyplEyZZRCJhXHPqORYh1EfV58bNiVLWtJ5JGFK4HDqPBJD1IZ4ZI/eiUw2n
	 bzKqIsk7wMx9Wvyo7tEcGY8zHEpkm77xdr4aw/ZX2l/TXgb/jV+ULXWHrnLUWOlrykTGJ
	 3KM9V3QbT5FHaWRs9QMXLXGmNDyjnD/pwfx98foLL0YW3YRRAOIvTErbxI1AQWU6GNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428282;
	bh=VyOwTty784zIwqdch+c69xA2dTPQO5IgzfQ31vNOl0M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H/eSXbGs2Snmj78gr8YmUIpj9In3JGMNvkWHXcjPHBqmbZdbXKt6RsGKnzurDLwqL
	 PoBiP+u6mnErpTUYRPJsNxXIR+AEuVhQXAnUgvL+imAAHNcLIZFoNtXUrYkEcu53gX
	 /DXxVZnGFNc5ExAM5sA8b6Xo+ZKwBwvyVmTJT9Lgo9blTq1fOG/0UXEHhU1rJzr6KZ
	 WNKE5bAhDFa7o1hXD0BtJQjWIQi5vZpkRzJMNueaVJQ5lCjb3nkrMly9hXgponhR+M
	 81FGeyahZWAjlqnWADhVXI1azh+KEloqnA3KrLzCCWtXvI7VqNRflKhKvnhK9tE+IQ
	 sizY3n0ATckFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5059882126;
	Wed, 16 Dec 2026 13:38:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B94F425C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:38:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9ED1060663
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:38:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0JZM7-jwO5v1 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E043B605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=WhQ+/S7F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E043B605DF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:37:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AE231620C6;
 Wed, 16 Dec 2026 13:37:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADCA1F00936;
 Wed, 16 Dec 2026 13:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428278;
 bh=VyOwTty784zIwqdch+c69xA2dTPQO5IgzfQ31vNOl0M=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=WhQ+/S7FqeDJNI1+MTEr7XIpN7Ln9ogUtC3DwNtGlTOpz80+h6ZNCcBLpZ7FyHxCf
 WLxJuSXNcwKSj700Fm58gbxBuuwgqtiZZD2QHPbiwpoVpDCN9/E70lkSoGJo3XAqct
 IAitW9Uas8RQGFpkYfJYMdW0azx3+YfFvl9lA4xHVTWoUuTm3z4tkY8vYxwujlGLdW
 jpoAM7iD/JqgJOhv9kozhAg6suikXOt/bw4LMb/IdCvbwdH796sIjSvK/9SlE515+2
 PULORHWHuIVHU0FOiiQyhDCK/z/PvG9QWkdVR3CGV5LJmlr3czi2PEO3g6b3NZ26d3
 0fK9bTi5Z+DIQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] drivers: soc: qcom: smem: clear cached pointer on
 init failure
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, sjg@chromium.org, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207123558.3679124-1-aswin.murugan@oss.qualcomm.com>
References: <20261207123558.3679124-1-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:07:49 +0530
Message-Id: <179742826901.2855751.7805409953835437134.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1180;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=5wTqEn8CgYrgWCNd78i8hbq06f3jyXnus1vrD58X0Tg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVphjXhk2/H6Jz+aDiBjfHjgN80VmiqYGHX5Yu91//4
 /6c4FfuHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRkg6Gf0p3ja8etIpsWuIi
 +S31oEGJrL76f9F8m/psk3sibu4qsxj+8DOpPWDK/6XSYna8131N890z9wR8KmstJv9ayRo+47E
 CHwA=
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> qcom_smem_init() caches the SMEM pointer before initialization is
> fully validated. If initialization fails, the cached pointer remains
> set, causing subsequent calls to return success without retrying the
> setup.
> 
> Clear the cached pointer on all failure paths so later calls can
> retry initialization correctly.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
> index e20523e2cec..e5cf38715e5 100644
> --- a/drivers/soc/qcom/smem.c
> +++ b/drivers/soc/qcom/smem.c
> @@ -1040,8 +1040,10 @@ int qcom_smem_init(void)
>  	num_regions = 1;
>  
>  	node = ofnode_by_compatible(ofnode_root(), "qcom,smem");
> -	if (!ofnode_valid(node))
> +	if (!ofnode_valid(node)) {
> +		smem = NULL;

Subject prefix should rather be "soc: qcom: smem:" matching the file history.

Rather than resetting smem on every error path, this can be simplified
with a common error label, something like:

	if (!ofnode_valid(node)) {
		ret = -ENODEV;
		goto err;
	}
	[...]
	return 0;

err:
	smem = NULL;
	return ret;
}

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
