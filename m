Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC683606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CADg6ptL;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lBepafMy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8735381F23;
	Wed,  9 Dec 2026 20:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iZ8eu30dGSe0; Wed,  9 Dec 2026 20:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE45981F20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849572;
	b=S3asdNy4rj3/0UfZNBGzdg1h3jm81wORlAMB0eJzjTT7+DmQDx5SMiM60OYg8fv0gESG
	 6ZCuhZ/ovTBMAZSospeR7Cltb4iEue3gAOvRe1O/dj32rXTWROt6pY/+m7hNmUoCKDUct
	 sXyWexLnxnA6NkSxi9pJXA7a2GXWcFGCSOP682wmQ0zgy8T7oFNA3DxpM1OF3NkH+gjv7
	 ZUg6YjHer98SVZjWQbf9TGJxIijPlFNmov7ZzlYL8m8HhZQZ+Rw5WgV/y2uydIWyxs5st
	 Is5wsY+7750e+12KH3KaNCd0lJvZtV2JYNJgY+JTo6pkQeMX2ub7Y29w1fpUD2+G9og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kkOZc8VwbEUL64fFvTnUzM5A3EzIuuqeE+m9WwDT3VU=;
	b=mUamQn2xx4CbKO4wRSOD6NxrQIRoCA+ytPxZQd6yxik/Hk/PDfjsSwz3/WfbcoOCjptV
	 Dbfn0O2cqs7QQRfiQdetQDjYYhDHtWY2cYXeb1dE6KcMM+rqforOzJ+3dFngTH2WwH8ZB
	 KOugTZnZ3vLPYJcAqbvZFX16VE97a/uCaMOpnpYnNuBpwguhK+OQI8eVmzN+ziOgM3wAb
	 qdUz6dVhV12Vx1N49LjWOQI3Wt79xpuVgIIJIghz55UBrkkhklP4PGhHxBOZpQH9A4KxI
	 6qxVFrgmWcSCvRMjYllGi/fqWeXy72EmozLDGDENbfQo/HiS3Tf3dZ4xItmyTK9UmaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849572;
	bh=kkOZc8VwbEUL64fFvTnUzM5A3EzIuuqeE+m9WwDT3VU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CADg6ptLCG4r7/ZSqa7jooCIyI/ujLcCE2nq1cH9GgAekEqnfvZIZeoayxyYZpAtQ
	 2BQH9LUd5BNlp6Rx4cMBZBxolGshWvx3Lu/9ngFPVjZsT338ITrqKTfYR2ZKxAEkT/
	 PdcCtn8PGoyk0fPRDrQ0zHUOyQ3aAeLKmQTuOqj0tS67xpSkxwZrykFKcB5l4oWlAV
	 FYTV5gzLD7i4OE2cDQIY67ZDpfWLbS92xe5+RzvPO/PBZjnWPYKmGmX37vhx3V/d+b
	 axxzPBPkGkb1tv6t4VVTTxaEa8cOeaQZrlJ+yMs2LpHH/8UD0CY9dqr/BBNCp/ebXZ
	 E+wEqyTpAaVvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE45981F20;
	Wed,  9 Dec 2026 20:52:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 580F82FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E59A605DB
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LscfSCQh8luu for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:52:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87EBA60A5B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=lBepafMy
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 87EBA60A5B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:52:47 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-48ed0b68895so878614fac.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796849567; x=1797454367;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kkOZc8VwbEUL64fFvTnUzM5A3EzIuuqeE+m9WwDT3VU=;
 b=lBepafMyXRlbOwT4/Vmz3HJIAI8HGEPxEhgLL+pailJSuYDx0BzpnilUqgpI2pW5AT
 FWI/pkxv9DutOeGwWyseCSv3ncM9bfF8NQl3jUIrhgtdXKYo5vGfFk/rvX9j08rz3OZp
 UMFru9z1UfkC36jWhL+JYHkGQBNpebx7NalKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849567; x=1797454367;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kkOZc8VwbEUL64fFvTnUzM5A3EzIuuqeE+m9WwDT3VU=;
 b=DB+aZ+WMgv3yyemM1r3rULj6JI9r1R48qQf+GiuvRfat860RGAwlMIdApWZymRa4+Z
 gr4w2VO9ijOhdMID2EsgtHuTQY243qBaZzIdDN5aTQb3OXEA44XwRe/vQ3G8BOrbasfV
 UUidMGgD0gRr9FIFN+E6RSLVvCISdCw7ELS5JmunOk9dbF2soDzsboCQ3hTMLfBi26dI
 OSHAZDG0VBTKVwC+vdEcfaWtutBDicNSRs93/lOMhI2saqUJTsUe7Y0f/9h/TSz8zf1V
 aTcL5iTQLaIzjRuqunhv8EIuqwaxlXM+9W7KJLNTSsFnLwkNlFtbgKOJ3ULO/kPmffvi
 8ZoQ==
X-Gm-Message-State: AB4q+uEeb0CmsmosAtphaw1Dd2+B4gPUiWHOt08GMeKNtrdeAgU12BFA
 tCMCDLjxAWuWnnRAEihxG2kx9hAe4lsyd1gC6WfXByGTD9KFvUNFk2M3f/bofma8BE4=
X-Gm-Gg: AZFdTZc9+JL2+a241LISWfbiGWJEw9Rnk6ZLpfOpjEx+R1T12xKumLAtf0lsqen+Csd
 y7qW3p2+gNLujMnahjUN4NOjJvfIj920S7IQUESaxZ471uLcFlTGdigFmmKju9/GUcu3SaXNwwe
 Re1jtMy6ByjXdz5VqI9tDPPdlQQdTgZSwSRYkrTyfaJ95y1mGfUtF4NfK9QuFzLxSNhdyM8EdE9
 8KK/Xs/IC/T3UnVAvpQX3K8Y4m5OiGrNiN/pAOQd8Nm60zNCjeAI3oF9l/c73z/EMnsH1rLWhDC
 RgeuXHsk7KfTt/+T0waXMMQLSD30/+5PJKhkQx4OwEMFrRsZNMKEUupe6Tvz9w/+wBeaUAB6nRn
 +K1vBXbizmRIPQU2NTOFsBnck3VvEZVQFPBl09VBhUbTmgakfk1ZbbCSLhw1RzbEd/+FCKNc/F6
 Ia65oyGHCt2GYvYYQIc9OXwmjt0O0rLIAQGsjJHs+UKqknfQREbf/IBmne67CgX4Ik+NxdJjgo0
 DK3Ir7r3qtJ6ADMbU/g0y7wnYbvaA6pke69uLfoVcGXf04dJgZvMeu0foh+gyu6d5dcwk+v5MSR
 7Kk8Cq22jjgCYD+l8BA/+m3K1+OUEmqlogXac+KJmiZ7VdXWZePOLAI31CM/LqZvBYHVjyQrn6q
 UuTcp5A8dzD+Ugozwl+cz2fD1PQJXPWOm8AMVQnDpP62TPP8bUaFGZvLKMc7RJ2TKP7tp6jCAYq
 zsfIAJt0DqC2G0G4WZBrp1SlampT/GTw==
X-Received: by 2002:a05:6870:5b94:b0:483:67d7:e045 with SMTP id
 586e51a60fabf-4f514e5c4cbmr3334854fac.17.1796849567093; 
 Wed, 09 Dec 2026 12:52:47 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1f0e648sm2778217fac.16.2026.12.09.12.52.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:52:46 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>, 
 Anthony Pighin <anthony.pighin@nokia.com>, vincent.stehle@arm.com, 
 marek.vasut+renesas@mailbox.org
In-Reply-To: <axkTzHEWMCmceCUf@nxa18884-linux-1.ap.freescale.net>
References: <axkTzHEWMCmceCUf@nxa18884-linux-1.ap.freescale.net>
Subject: Re: [GIT PULL] Please pull fsl-qoriq-next-2026-12-09
Message-Id: <179684956598.2708081.11921654224617649779.b4-ty@konsulko.com>
Date: Wed, 09 Dec 2026 14:52:45 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 16:39:40 +0800, Peng Fan wrote:

> Please pull fsl-qoriq-next-2026-12-09 for next
> 
> --------------------------------------------------------------
> Several updates regarding scmi:
>  - Handle domain version/protocol attribute for reset/voltage
>  - Add scmi thermal/powercap/telemetry support
>  - Export discovery functions for clk/reset/regulator
>  - Avoid buffer leak when discover protocol lists
>  - Add scmi impl command
> fsl crypto update:
> Add DCP SHA1/SHA256 hardware acceleration
> Invalidate of the output ring before each read
> Drop abandoned jobs' results.
> -------------------------------------------------------------
> 
> [...]

Merged into u-boot/next-for-ty, thanks!

-- 
Tom


